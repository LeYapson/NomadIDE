import 'dart:io';
import 'dart:typed_data';

import 'package:nomad_cloud_compiler/nomad_cloud_compiler.dart';
import 'package:nomad_compile_api/nomad_compile_api.dart';
import 'package:test/test.dart';

import 'support.dart';

/// Une ligne Intel HEX avec sa somme de contrôle.
String hexLine(int type, int address, List<int> data) {
  final bytes = [data.length, (address >> 8) & 0xFF, address & 0xFF, type, ...data];
  final sum = (0x100 - bytes.fold<int>(0, (s, b) => s + b) % 0x100) % 0x100;
  return ':${[...bytes, sum].map((b) => b.toRadixString(16).padLeft(2, '0').toUpperCase()).join()}';
}

int u32(Uint8List b, int offset) => ByteData.sublistView(b).getUint32(offset, Endian.little);

void main() {
  group('hexToUf2', () {
    test('une page : en-tête UF2, famille, adresse, trous à 0xFF', () {
      final hex = [
        hexLine(0x04, 0, [0x00, 0x02]), // adresses 0x0002xxxx
        hexLine(0x00, 0x6000, [1, 2, 3, 4]),
        hexLine(0x01, 0, []),
      ].join('\r\n');

      final uf2 = hexToUf2(hex, familyId: uf2FamilyNrf52840);

      expect(uf2.length, 512);
      expect(u32(uf2, 0), 0x0A324655);
      expect(u32(uf2, 4), 0x9E5D5157);
      expect(u32(uf2, 8), 0x2000, reason: 'drapeau « familyID présent »');
      expect(u32(uf2, 12), 0x26000);
      expect(u32(uf2, 16), 256);
      expect(u32(uf2, 20), 0);
      expect(u32(uf2, 24), 1);
      expect(u32(uf2, 28), 0xADA52840);
      expect(u32(uf2, 508), 0x0AB16F30);
      expect(uf2.sublist(32, 36), [1, 2, 3, 4]);
      expect(uf2[36], 0xFF);
      expect(Uf2Check.family(uf2), 0xADA52840);
    });

    test('données sur deux pages : deux blocs numérotés, triés par adresse', () {
      final hex = [
        hexLine(0x02, 0, [0x26, 0x00]), // segment : base 0x26000
        hexLine(0x00, 0x0100, [9]),
        hexLine(0x00, 0x00FF, [8]),
        hexLine(0x01, 0, []),
      ].join('\n');

      final uf2 = hexToUf2(hex, familyId: uf2FamilyNrf52840);

      expect(uf2.length, 1024);
      expect(u32(uf2, 12), 0x26000);
      expect(uf2[32 + 0xFF], 8);
      expect(u32(uf2, 512 + 12), 0x26100);
      expect(uf2[512 + 32], 9);
      expect(u32(uf2, 512 + 20), 1);
      expect(u32(uf2, 512 + 24), 2);
    });

    test('somme de contrôle fausse : refusée avec le numéro de ligne', () {
      expect(
        () => hexToUf2(':0400000001020304F3\n', familyId: uf2FamilyNrf52840),
        throwsA(isA<HexFormatException>().having((e) => e.line, 'line', 1)),
      );
    });

    test('sans données : refusé', () {
      expect(() => hexToUf2(':00000001FF\n', familyId: uf2FamilyNrf52840), throwsA(isA<HexFormatException>()));
    });
  });

  group('préambule de croquis', () {
    late Directory dir;
    setUp(() => dir = Directory.systemTemp.createTempSync('nomad_prelude_'));
    tearDown(() => dir.deleteSync(recursive: true));

    test('nice!nano : TinyUSB, LED sur 15, puis #line 1 pour garder les numéros de ligne', () {
      File('${dir.path}/blink.ino').writeAsStringSync('void setup(){}\nvoid loop(){}\n');

      prepareSketch(dir, 'blink', CompileBoard.nicenano);

      final lines = File('${dir.path}/blink.ino').readAsLinesSync();
      expect(lines.first, '#include <Adafruit_TinyUSB.h>');
      expect(lines, containsAllInOrder(['#undef LED_BUILTIN', '#define LED_BUILTIN 15', '#line 1', 'void setup(){}']));
      // Le programme redémarre en bootloader UF2 quand l'app ouvre son port à la vitesse convenue.
      expect(lines.join('\n'), allOf(contains('tud_cdc_line_coding_cb'), contains('bit_rate == $nrf52Uf2TouchBaud'), contains('enterUf2Dfu()')));
    });

    test('autres cartes : le croquis est laissé tel quel', () {
      File('${dir.path}/blink.ino').writeAsStringSync('void setup(){}\n');
      for (final board in CompileBoard.values.where((b) => b != CompileBoard.nicenano)) {
        prepareSketch(dir, 'blink', board);
        expect(sketchPrelude(board), isNull);
      }
      expect(File('${dir.path}/blink.ino').readAsStringSync(), 'void setup(){}\n');
    });
  });

  test('job nice!nano : le .hex produit par le cœur devient un .uf2 à flasher', () async {
    final work = Directory.systemTemp.createTempSync('nomad_nrf_job_');
    addTearDown(() => work.deleteSync(recursive: true));
    final jobs = JobManager(config: testConfig(work), runner: succeedingRunner());

    final id = jobs.submit(board: CompileBoard.nicenano, zipBytes: zipOf({'blink.ino': 'void setup(){}\nvoid loop(){}'})).id;
    await eventually(() => jobs.status(id)!.state.isFinished);

    final status = jobs.status(id)!;
    expect(status.state, BuildState.succeeded);
    expect(status.board, 'nicenano');
    final uf2 = status.artifacts.singleWhere((a) => a.role == ArtifactRole.uf2);
    expect(uf2.name, 'blink.ino.uf2');
    expect(Uf2Check.family(jobs.artifactFile(id, uf2.name)!.readAsBytesSync()), 0xADA52840);
    await jobs.dispose();
  });

  test('le catalogue des en-têtes fournis range le paquet adafruit dans la famille nRF52', () {
    final catalog = BuiltinCatalog.parse(
      '/data/packages/adafruit/hardware/nrf52/1.7.0/libraries/Bluefruit52Lib/src/bluefruit.h\n',
    );
    expect(catalog.forFamily(CompileFamily.nrf52).libraries, contains('Bluefruit52Lib'));
    expect(catalog.forFamily(CompileFamily.nrf52).headers, contains('bluefruit.h'));
  });
}

/// Lecture minimale d'un UF2 pour les tests.
abstract final class Uf2Check {
  static int family(Uint8List uf2) => u32(uf2, 28);
}
