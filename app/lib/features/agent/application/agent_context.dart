import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nomad_compile_api/nomad_compile_api.dart';

import '../../compile/application/compile_controller.dart';
import '../../compile/data/project_config.dart';
import '../../editor/application/editor_controller.dart';
import '../../projects/application/projects_controller.dart';
import '../../../app/providers.dart';

/// Ce que l'agent sait du travail en cours, joint à chaque message de l'utilisateur.
class AgentContext {
  const AgentContext({
    this.project,
    this.fileName,
    this.fileText,
    this.board,
    this.compileFailed = false,
    this.errors = const [],
    this.warnings = const [],
  });

  final String? project;

  /// Fichier actif de l'éditeur (chemin dans le projet s'il y en a un).
  final String? fileName;
  final String? fileText;

  /// Carte de compilation du projet (`nomad.json`), ou celle de la dernière compilation.
  final CompileBoard? board;

  /// La dernière compilation de ce projet a échoué ; ses diagnostics suivent.
  final bool compileFailed;
  final List<Diagnostic> errors;
  final List<Diagnostic> warnings;

  /// Au-delà, le fichier est tronqué (et l'agent le sait) : un fichier énorme coûterait cher à chaque message.
  static const maxFileChars = 60000;

  bool get isEmpty => fileName == null && board == null && errors.isEmpty && project == null;

  /// Bloc de texte placé avant la question. Lignes numérotées : les erreurs de compilation donnent des numéros
  /// de ligne, l'agent doit pouvoir s'y retrouver.
  String render() {
    final b = StringBuffer('<contexte_nomadide>\n');
    if (project != null) b.writeln('Projet : $project');
    final board = this.board;
    if (board != null) {
      b.writeln('Carte de compilation : ${board.label} (cœur Arduino ${board.fqbn})');
      final note = boardNote(board);
      if (note != null) b.writeln(note);
    }
    final fileName = this.fileName;
    final fileText = this.fileText;
    if (fileName != null && fileText != null) {
      final truncated = fileText.length > maxFileChars;
      final text = truncated ? fileText.substring(0, maxFileChars) : fileText;
      final lines = text.split('\n');
      final width = '${lines.length}'.length;
      b.writeln('Fichier ouvert dans l\'éditeur : $fileName (${lines.length} lignes${truncated ? ', tronqué' : ''})');
      b.writeln('```${_fence(fileName)}');
      for (final (i, line) in lines.indexed) {
        b.writeln('${'${i + 1}'.padLeft(width)}| ${line.trimRight()}');
      }
      b.writeln('```');
    }
    if (compileFailed || errors.isNotEmpty || warnings.isNotEmpty) {
      b.writeln(compileFailed ? 'Dernière compilation : échec.' : 'Dernière compilation : réussie.');
      for (final d in [...errors, ...warnings]) {
        final where = '${d.file}:${d.line}${d.column == null ? '' : ':${d.column}'}';
        b.writeln('- $where ${d.severity == DiagnosticSeverity.error ? 'erreur' : 'avertissement'} : ${d.message}');
      }
    }
    b.write('</contexte_nomadide>');
    return b.toString();
  }

  /// Ce que l'app fait à la compilation de certaines cartes : l'agent doit le savoir pour ne pas le contredire.
  static String? boardNote(CompileBoard board) => switch (board) {
        CompileBoard.nicenano => 'NomadIDE ajoute en tête du croquis, à la compilation : '
            '#include <Adafruit_TinyUSB.h> (nécessaire à Serial), LED_BUILTIN redéfinie sur P0.15 (la LED rouge ; '
            'la bleue indique seulement la charge), et un rappel USB qui ramène la carte au bootloader quand l\'app '
            'flashe. Broches : P0.n = n, P1.n = 32 + n.',
        CompileBoard.picow => 'Pico W : la LED de la carte est reliée à la puce Wi-Fi (LED_BUILTIN la gère).',
        _ => null,
      };

  static String _fence(String name) {
    final lower = name.toLowerCase();
    if (lower.endsWith('.py')) return 'python';
    if (lower.endsWith('.ino') || lower.endsWith('.cpp') || lower.endsWith('.h') || lower.endsWith('.hpp')) return 'cpp';
    if (lower.endsWith('.c')) return 'c';
    if (lower.endsWith('.json')) return 'json';
    return '';
  }
}

/// Rassemble le contexte au moment de l'envoi.
Future<AgentContext> gatherAgentContext(Ref ref) async {
  final document = ref.read(editorProvider).active;
  final project = ref.read(projectsProvider).current;
  final compile = ref.read(compileProvider);

  CompileBoard? board;
  if (project != null) {
    try {
      board = (await ProjectConfig.read(await ref.read(projectStoreProvider.future), project)).board;
    } catch (_) {
      // pas de stockage : on se contente de la dernière compilation
    }
  }
  final sameProject = compile.project != null && compile.project == project;
  board ??= sameProject ? compile.board : null;

  return AgentContext(
    project: project,
    fileName: document == null ? null : (document.localPath ?? document.boardPath ?? document.name),
    fileText: document?.controller.text,
    board: board,
    compileFailed: sameProject && compile.phase == CompilePhase.failed,
    errors: sameProject ? compile.errors : const [],
    warnings: sameProject ? compile.warnings : const [],
  );
}
