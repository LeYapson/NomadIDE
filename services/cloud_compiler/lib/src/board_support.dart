import 'dart:io';
import 'dart:typed_data';

import 'package:nomad_compile_api/nomad_compile_api.dart';
import 'package:path/path.dart' as p;

/// Identifiant de famille UF2 des nRF52840 (bootloader UF2 d'Adafruit).
const int uf2FamilyNrf52840 = 0xADA52840;

/// Texte ajouté en tête du croquis principal pour [board], ou `null` s'il n'en faut pas.
///
/// nice!nano : le cœur d'Adafruit ne lie la pile USB (donc `Serial`) que si le croquis inclut
/// `Adafruit_TinyUSB.h`, et la carte de référence utilisée (kit Nordic) a sa LED sur P0.13 ; celle de la
/// nice!nano est sur P0.15. Le rappel de TinyUSB `tud_cdc_line_coding_cb` (faible, libre dans le cœur) fait
/// redémarrer la carte dans le bootloader UF2 quand le port est ouvert à [nrf52Uf2TouchBaud] : l'app flashe
/// ainsi sans qu'on relie RST à GND. `#line 1` remet la numérotation à 1 : les erreurs pointent toujours la
/// bonne ligne du fichier de l'utilisateur.
String? sketchPrelude(CompileBoard board) => switch (board) {
      CompileBoard.nicenano => '#include <Adafruit_TinyUSB.h>\n'
          '#undef LED_BUILTIN\n'
          '#define LED_BUILTIN 15\n'
          'extern "C" void tud_cdc_line_coding_cb(uint8_t itf, cdc_line_coding_t const* coding) {\n'
          '  if (itf == 0 && coding->bit_rate == $nrf52Uf2TouchBaud) enterUf2Dfu();\n'
          '}\n'
          '#line 1\n',
      _ => null,
    };

/// Ajoute [sketchPrelude] en tête de `<sketchName>.ino` dans [sketchDir], s'il y en a un pour [board].
void prepareSketch(Directory sketchDir, String sketchName, CompileBoard board) {
  final prelude = sketchPrelude(board);
  if (prelude == null) return;
  final main = File(p.join(sketchDir.path, '$sketchName.ino'));
  if (!main.existsSync()) return;
  main.writeAsBytesSync([...prelude.codeUnits, ...main.readAsBytesSync()]);
}

/// Après une compilation réussie : le cœur nRF52 ne produit qu'un `.hex` ; on en tire le `.uf2` à copier sur
/// le disque du bootloader. Sans effet pour les autres familles.
Future<void> convertOutputs(Directory outDir, CompileBoard board) async {
  if (board.family != CompileFamily.nrf52 || !await outDir.exists()) return;
  await for (final entity in outDir.list(followLinks: false)) {
    if (entity is! File) continue;
    final name = p.basename(entity.path);
    if (!name.toLowerCase().endsWith('.hex') || name.toLowerCase().endsWith('.with_bootloader.hex')) continue;
    final uf2 = hexToUf2(await entity.readAsString(), familyId: uf2FamilyNrf52840);
    await File(p.join(outDir.path, '${name.substring(0, name.length - 4)}.uf2')).writeAsBytes(uf2);
  }
}

/// Fichier Intel HEX mal formé.
class HexFormatException implements FormatException {
  const HexFormatException(this.message, {this.line});

  @override
  final String message;

  /// Ligne fautive (à partir de 1).
  final int? line;

  @override
  int? get offset => null;

  @override
  Object? get source => null;

  @override
  String toString() => 'HexFormatException: $message${line == null ? '' : ' (ligne $line)'}';
}

/// Convertit un fichier Intel HEX en UF2 : un bloc de 256 octets par page de 256 octets contenant des
/// données, les trous remplis de 0xFF (comme `uf2conv.py -c -f <famille>`).
Uint8List hexToUf2(String hex, {required int familyId}) {
  final memory = <int, int>{};
  var base = 0;
  var lineNo = 0;
  for (final raw in hex.split('\n')) {
    lineNo++;
    final line = raw.trim();
    if (line.isEmpty) continue;
    if (!line.startsWith(':') || line.length < 11 || line.length.isEven) {
      throw HexFormatException('Ligne Intel HEX invalide.', line: lineNo);
    }
    final bytes = <int>[];
    for (var i = 1; i < line.length; i += 2) {
      final byte = int.tryParse(line.substring(i, i + 2), radix: 16);
      if (byte == null) throw HexFormatException('Caractère non hexadécimal.', line: lineNo);
      bytes.add(byte);
    }
    final count = bytes[0];
    if (bytes.length != count + 5) throw HexFormatException('Longueur de ligne incohérente.', line: lineNo);
    if (bytes.fold<int>(0, (sum, b) => sum + b) & 0xFF != 0) {
      throw HexFormatException('Somme de contrôle fausse.', line: lineNo);
    }
    final address = (bytes[1] << 8) | bytes[2];
    final type = bytes[3];
    final data = bytes.sublist(4, 4 + count);
    switch (type) {
      case 0x00:
        for (var i = 0; i < data.length; i++) {
          memory[base + address + i] = data[i];
        }
      case 0x01:
        break;
      case 0x02:
        base = ((data[0] << 8) | data[1]) << 4;
      case 0x04:
        base = ((data[0] << 8) | data[1]) << 16;
      default:
        // 0x03 et 0x05 : adresse de démarrage, sans effet sur le contenu de la flash.
        break;
    }
    if (type == 0x01) break;
  }
  if (memory.isEmpty) throw const HexFormatException('Le fichier ne contient aucune donnée.');

  final pages = memory.keys.map((a) => a & ~0xFF).toSet().toList()..sort();
  final out = Uint8List(pages.length * 512);
  final view = ByteData.sublistView(out);
  for (var i = 0; i < pages.length; i++) {
    final o = i * 512;
    view
      ..setUint32(o, 0x0A324655, Endian.little)
      ..setUint32(o + 4, 0x9E5D5157, Endian.little)
      ..setUint32(o + 8, 0x00002000, Endian.little) // familyID présent
      ..setUint32(o + 12, pages[i], Endian.little)
      ..setUint32(o + 16, 256, Endian.little)
      ..setUint32(o + 20, i, Endian.little)
      ..setUint32(o + 24, pages.length, Endian.little)
      ..setUint32(o + 28, familyId, Endian.little)
      ..setUint32(o + 508, 0x0AB16F30, Endian.little);
    for (var j = 0; j < 256; j++) {
      out[o + 32 + j] = memory[pages[i] + j] ?? 0xFF;
    }
  }
  return out;
}
