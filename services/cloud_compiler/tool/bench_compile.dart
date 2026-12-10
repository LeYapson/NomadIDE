// Mesure le coût d'une compilation du service : durée, attente en file, taille des binaires et, avec
// `--docker-stats` (à lancer sur la machine qui exécute Docker), CPU et mémoire du conteneur.
//
//   NOMAD_TOKEN=<jeton> dart run tool/bench_compile.dart --url http://127.0.0.1:8787 --runs 3
//
// Options :
//   --url <adresse>      service à mesurer (défaut http://127.0.0.1:8787)
//   --runs <n>           compilations par cas (défaut 3 ; la première est « à froid », sans rien de plus : le
//                        service n'a aucun cache de compilation, chaque build repart de zéro)
//   --parallel <p>       compilations lancées en même temps (défaut 1) ; au-delà de NOMAD_MAX_JOBS elles font la file
//   --boards a,b,c       cartes à mesurer (défaut esp32,esp32s3,rp2040,picow)
//   --docker-stats       échantillonne `docker stats` pour le CPU et la mémoire de chaque conteneur
//
// Le jeton est lu dans NOMAD_TOKEN (jamais en argument : il finirait dans l'historique du terminal).
import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:archive/archive.dart';
import 'package:nomad_compile_api/nomad_compile_api.dart';

const _blink = '''
void setup() { pinMode(LED_BUILTIN, OUTPUT); }
void loop() { digitalWrite(LED_BUILTIN, HIGH); delay(500); digitalWrite(LED_BUILTIN, LOW); delay(500); }
''';

/// Un croquis qui tire le Wi-Fi et un serveur web : le cas le plus lourd d'un projet courant.
const _web = '''
#include <WiFi.h>
#include <WebServer.h>
WebServer server(80);
void setup() {
  WiFi.begin("ssid", "password");
  server.on("/", []() { server.send(200, "text/plain", "bonjour"); });
  server.begin();
}
void loop() { server.handleClient(); }
''';

class _Case {
  const _Case(this.board, this.name, this.source);
  final String board;
  final String name;
  final String source;
}

class _Result {
  _Result(this.c, this.run);
  final _Case c;
  final int run;
  BuildState state = BuildState.failed;
  int wallMs = 0;
  int? serviceMs;
  int artifactBytes = 0;
  double? cpuSeconds;
  double? peakMemMb;
  String? note;
}

Future<void> main(List<String> args) async {
  String option(String name, String fallback) {
    final i = args.indexOf(name);
    return i >= 0 && i + 1 < args.length ? args[i + 1] : fallback;
  }

  final token = Platform.environment['NOMAD_TOKEN'] ?? '';
  if (token.length < 24) {
    stderr.writeln('NOMAD_TOKEN manquant (24 caractères minimum).');
    exit(64);
  }
  final base = Uri.parse(option('--url', 'http://127.0.0.1:8787'));
  final runs = int.tryParse(option('--runs', '3')) ?? 3;
  final parallel = (int.tryParse(option('--parallel', '1')) ?? 1).clamp(1, 16);
  final boards = option('--boards', 'esp32,esp32s3,rp2040,picow').split(',');
  final dockerStats = args.contains('--docker-stats');

  final client = HttpClient();
  final health = await _getJson(client, base.resolve('/v1/health'), token);
  stdout.writeln('Service ${health['version']} : ${health['running']} en cours, ${health['queued']} en file.');

  final cases = [
    for (final b in boards) _Case(b, 'blink', _blink),
    for (final b in boards)
      if (b != 'rp2040') _Case(b, 'web', _web),
  ];

  final results = <_Result>[];
  for (final c in cases) {
    for (var batchStart = 0; batchStart < runs; batchStart += parallel) {
      final batch = [for (var i = batchStart; i < runs && i < batchStart + parallel; i++) i];
      final out = await Future.wait([for (final i in batch) _runOne(client, base, token, c, i, dockerStats)]);
      results.addAll(out);
      for (final r in out) {
        stdout.writeln('${c.board.padRight(8)} ${c.name.padRight(6)} #${r.run + 1}: ${r.state.name.padRight(9)} '
            'total ${_s(r.wallMs)} (service ${r.serviceMs == null ? '?' : _s(r.serviceMs!)}) '
            '${r.artifactBytes ~/ 1024} Ko${r.cpuSeconds == null ? '' : ', CPU ${r.cpuSeconds!.toStringAsFixed(0)} s, mémoire max ${r.peakMemMb!.toStringAsFixed(0)} Mo'}'
            '${r.note == null ? '' : '  [${r.note}]'}');
      }
    }
  }
  client.close();
  _summary(results, parallel);
}

String _s(int ms) => '${(ms / 1000).toStringAsFixed(1)} s';

Future<Map<String, Object?>> _getJson(HttpClient client, Uri uri, String token) async {
  final request = await client.getUrl(uri);
  request.headers.set('Authorization', 'Bearer $token');
  final response = await request.close();
  final body = await response.transform(utf8.decoder).join();
  if (response.statusCode != 200) throw StateError('GET $uri : ${response.statusCode} $body');
  return (jsonDecode(body) as Map).cast();
}

Future<_Result> _runOne(HttpClient client, Uri base, String token, _Case c, int run, bool dockerStats) async {
  final result = _Result(c, run);
  final archive = Archive()..addFile(ArchiveFile.bytes('bench.ino', utf8.encode(c.source)));
  final zip = ZipEncoder().encode(archive);
  final stopwatch = Stopwatch()..start();

  final post = await client.postUrl(base.resolve('/v1/builds').replace(queryParameters: {'board': c.board, 'sketch': 'bench'}));
  post.headers
    ..set('Authorization', 'Bearer $token')
    ..contentType = ContentType('application', 'zip');
  post.add(zip);
  final response = await post.close();
  final body = await response.transform(utf8.decoder).join();
  if (response.statusCode != 202) {
    result.note = 'refusé : ${response.statusCode}';
    result.wallMs = stopwatch.elapsedMilliseconds;
    return result;
  }
  final id = (jsonDecode(body) as Map)['id'] as String;

  final sampler = dockerStats ? (_DockerSampler('nomad-build-$id')..start()) : null;
  BuildStatus status;
  while (true) {
    status = BuildStatus.fromJson(await _getJson(client, base.resolve('/v1/builds/$id'), token));
    if (status.state.isFinished) break;
    await Future<void>.delayed(const Duration(milliseconds: 500));
  }
  stopwatch.stop();
  await sampler?.stop();

  result
    ..state = status.state
    ..wallMs = stopwatch.elapsedMilliseconds
    ..serviceMs = status.durationMs
    ..artifactBytes = [for (final a in status.artifacts) a.size].fold(0, (a, b) => a + b);
  if (sampler != null && sampler.samples > 0) {
    result
      ..cpuSeconds = sampler.cpuSeconds
      ..peakMemMb = sampler.peakMemMb;
  }
  if (status.state != BuildState.succeeded) result.note = (status.message ?? '').split('\n').first;
  // Libère le build côté service.
  try {
    final delete = await client.deleteUrl(base.resolve('/v1/builds/$id'));
    delete.headers.set('Authorization', 'Bearer $token');
    await (await delete.close()).drain<void>();
  } catch (_) {}
  return result;
}

/// Échantillonne `docker stats` du conteneur d'un build. Approximatif : un échantillon prend 1 à 2 s, donc les
/// compilations très courtes sont sous-estimées ; le CPU est la somme (pourcentage × durée entre deux échantillons).
class _DockerSampler {
  _DockerSampler(this.container);

  final String container;
  bool _running = false;
  Future<void>? _loop;
  int samples = 0;
  double cpuSeconds = 0;
  double peakMemMb = 0;

  void start() {
    _running = true;
    _loop = _sample();
  }

  Future<void> stop() async {
    _running = false;
    await _loop;
  }

  Future<void> _sample() async {
    var last = DateTime.now();
    while (_running) {
      final r = await Process.run('docker', ['stats', '--no-stream', '--format', '{{.CPUPerc}}|{{.MemUsage}}', container]);
      final now = DateTime.now();
      if (r.exitCode == 0) {
        final parts = (r.stdout as String).trim().split('|');
        if (parts.length == 2) {
          final cpu = double.tryParse(parts[0].replaceAll('%', '')) ?? 0;
          cpuSeconds += cpu / 100 * now.difference(last).inMilliseconds / 1000;
          peakMemMb = _max(peakMemMb, _megabytes(parts[1].split('/').first.trim()));
          samples++;
        }
      }
      last = now;
    }
  }

  static double _max(double a, double b) => a > b ? a : b;

  static double _megabytes(String text) {
    final m = RegExp(r'([\d.]+)\s*([KMG]i?B)').firstMatch(text);
    if (m == null) return 0;
    final value = double.parse(m.group(1)!);
    return switch (m.group(2)![0]) { 'K' => value / 1024, 'G' => value * 1024, _ => value };
  }
}

void _summary(List<_Result> results, int parallel) {
  stdout.writeln('\n=== Résumé (médiane des compilations réussies ; « froid » = première du cas) ===');
  final groups = <String, List<_Result>>{};
  for (final r in results) {
    groups.putIfAbsent('${r.c.board} ${r.c.name}', () => []).add(r);
  }
  for (final entry in groups.entries) {
    final ok = entry.value.where((r) => r.state == BuildState.succeeded).toList();
    final failed = entry.value.length - ok.length;
    if (ok.isEmpty) {
      stdout.writeln('${entry.key.padRight(14)} aucune réussie (${entry.value.length} échec(s))');
      continue;
    }
    final service = [for (final r in ok) r.serviceMs ?? r.wallMs]..sort();
    final median = service[service.length ~/ 2];
    final cold = ok.first.serviceMs ?? ok.first.wallMs;
    final cpu = [for (final r in ok) if (r.cpuSeconds != null) r.cpuSeconds!]..sort();
    final mem = [for (final r in ok) if (r.peakMemMb != null) r.peakMemMb!];
    stdout.writeln('${entry.key.padRight(14)} médiane ${_s(median)}, froid ${_s(cold)}, '
        'binaire ${ok.first.artifactBytes ~/ 1024} Ko'
        '${cpu.isEmpty ? '' : ', CPU ${cpu[cpu.length ~/ 2].toStringAsFixed(0)} s, mémoire max ${mem.reduce(_DockerSampler._max).toStringAsFixed(0)} Mo'}'
        '${failed > 0 ? ', $failed échec(s)' : ''}');
  }
  final all = [for (final r in results) if (r.state == BuildState.succeeded) r.serviceMs ?? r.wallMs]..sort();
  if (all.isNotEmpty) {
    final median = all[all.length ~/ 2];
    stdout.writeln('\nToutes cartes confondues : médiane ${_s(median)} par compilation. '
        'Avec NOMAD_MAX_JOBS compilations en parallèle, le service absorbe environ '
        '${(3600 * 1000 / median).toStringAsFixed(0)} compilations par heure et par emplacement.');
    if (parallel > 1) stdout.writeln('(mesuré avec $parallel compilations simultanées : la durée inclut la concurrence entre builds)');
  }
}
