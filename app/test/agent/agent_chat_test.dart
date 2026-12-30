import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:nomad_ai/nomad_ai.dart';
import 'package:nomad_compile_api/nomad_compile_api.dart';
import 'package:nomad_hal/nomad_hal.dart';
import 'package:nomad_mcu/app/providers.dart';
import 'package:nomad_mcu/features/agent/application/agent_context.dart';
import 'package:nomad_mcu/features/agent/application/agent_controller.dart';
import 'package:nomad_mcu/features/agent/application/ai_settings.dart';
import 'package:nomad_mcu/features/agent/data/secret_store.dart';
import 'package:nomad_mcu/features/agent/presentation/agent_panel.dart';
import 'package:nomad_mcu/l10n/l10n.dart';

import '../support/locale.dart';

/// Faux fournisseur : chaque appel à [stream] rejoue le script suivant et retient ce qui a été envoyé.
class ScriptedAiClient implements AiClient {
  ScriptedAiClient(this.config, this.scripts, this.sent);

  @override
  final AiConfig config;
  final List<Stream<AiEvent> Function()> scripts;
  final List<List<AiMessage>> sent;

  @override
  Stream<AiEvent> stream({required String system, required List<AiMessage> messages, List<AiTool> tools = const [], int maxTokens = 64000}) {
    sent.add([...messages]);
    return scripts.removeAt(0)();
  }

  @override
  Future<List<String>> listModels() async => const [];

  @override
  void close() {}
}

Stream<AiEvent> reply(String text, {AiStopReason stop = AiStopReason.endTurn}) async* {
  for (final word in text.split(' ')) {
    yield AiTextDelta('$word ');
  }
  yield AiTurnDone(
    message: AiMessage(AiRole.assistant, [AiText('$text ')]),
    stopReason: stop,
    usage: const AiUsage(inputTokens: 100, outputTokens: 20),
    model: 'mistral-large-2411',
  );
}

const readySettings = AiSettings(enabled: true, kind: AiProviderKind.openai, model: 'mistral-large-latest', apiKey: 'k', loaded: true);

class FixedAiSettings extends AiSettingsController {
  FixedAiSettings(this.value);
  final AiSettings value;

  @override
  AiSettings build() => value;
}

const blinkContext = AgentContext(
  project: 'blink',
  fileName: 'blink.ino',
  fileText: 'void setup() {\n  pinMode(LED_BUILTIN, OUTPUT)\n}',
  board: CompileBoard.nicenano,
  compileFailed: true,
  errors: [Diagnostic(file: 'blink.ino', line: 2, column: 30, severity: DiagnosticSeverity.error, message: "expected ';' before '}' token")],
);

void main() {
  group('contexte', () {
    test('projet, carte (avec ce que l\'app ajoute au croquis), fichier numéroté, erreurs', () {
      final text = blinkContext.render();
      expect(text, startsWith('<contexte_nomadide>'));
      expect(text, endsWith('</contexte_nomadide>'));
      expect(text, contains('Projet : blink'));
      expect(text, contains('nice!nano v2.0 (nRF52840) (cœur Arduino adafruit:nrf52:pca10056)'));
      expect(text, contains('LED_BUILTIN redéfinie sur P0.15'));
      expect(text, contains('```cpp\n1| void setup() {\n2|   pinMode(LED_BUILTIN, OUTPUT)\n3| }\n```'));
      expect(text, contains('Dernière compilation : échec.'));
      expect(text, contains("- blink.ino:2:30 erreur : expected ';' before '}' token"));
    });

    test('un très gros fichier est tronqué, et l\'agent le sait', () {
      final big = AgentContext(fileName: 'big.py', fileText: 'x = 1\n' * 20000).render();
      expect(big, contains('tronqué'));
      // 60 000 caractères du fichier, plus les numéros de ligne.
      expect(big.length, lessThan(AgentContext.maxFileChars * 3));
      expect(big, isNot(contains('20000| ')));
    });

    test('rien à joindre : contexte vide', () {
      expect(const AgentContext().isEmpty, isTrue);
    });
  });

  group('conversation', () {
    late List<Stream<AiEvent> Function()> scripts;
    late List<List<AiMessage>> sent;
    late ProviderContainer container;

    ProviderContainer make({AiSettings settings = readySettings, AgentContext context = blinkContext}) {
      final c = ProviderContainer(overrides: [
        aiSettingsProvider.overrideWith(() => FixedAiSettings(settings)),
        aiClientFactoryProvider.overrideWithValue((config) => ScriptedAiClient(config, scripts, sent)),
        agentContextProvider.overrideWithValue(() async => context),
      ]);
      addTearDown(c.dispose);
      c.listen(agentProvider, (_, __) {});
      return c;
    }

    setUp(() {
      scripts = [];
      sent = [];
    });

    test('la réponse arrive au fil de l\'eau ; le contexte part avec la question ; l\'historique est complété, jamais réécrit', () async {
      container = make();
      final controller = StreamController<AiEvent>();
      scripts.add(() => controller.stream);
      final sending = container.read(agentProvider.notifier).send('Pourquoi ça ne compile pas ?');
      await pumpEventQueue();

      controller.add(const AiTextDelta('Il manque '));
      await pumpEventQueue();
      expect(container.read(agentProvider).items.last.text, 'Il manque ');
      expect(container.read(agentProvider).items.last.streaming, isTrue);
      expect(container.read(agentProvider).busy, isTrue);

      controller
        ..add(const AiTextDelta('un point-virgule ligne 2.'))
        ..add(const AiTurnDone(
          message: AiMessage(AiRole.assistant, [AiText('Il manque un point-virgule ligne 2.')]),
          stopReason: AiStopReason.endTurn,
          usage: AiUsage(inputTokens: 900, outputTokens: 12),
          model: 'mistral-large-2411',
        ));
      await controller.close();
      await sending;

      final state = container.read(agentProvider);
      expect(state.busy, isFalse);
      expect(state.items.map((i) => i.kind), [AgentItemKind.user, AgentItemKind.assistant]);
      expect(state.items.first.text, 'Pourquoi ça ne compile pas ?');
      expect(state.items.first.contextSummary, (file: 'blink.ino', board: 'nice!nano v2.0 (nRF52840)', errors: 1));
      expect(state.items.last.text, 'Il manque un point-virgule ligne 2.');
      expect(state.usage.inputTokens, 900);
      expect(state.model, 'mistral-large-2411');

      final question = sent.single.single.text;
      expect(question, startsWith('<contexte_nomadide>'));
      expect(question, endsWith('Pourquoi ça ne compile pas ?'));

      // Deuxième question : les deux premiers messages sont renvoyés à l'identique.
      scripts.add(() => reply('De rien.'));
      await container.read(agentProvider.notifier).send('Merci', withContext: false);
      expect(sent[1].length, 3);
      expect(sent[1][0].text, question);
      expect(sent[1][1].text, 'Il manque un point-virgule ligne 2.');
      expect(sent[1][2].text, 'Merci');
      expect(container.read(agentProvider).usage.inputTokens, 1000);
    });

    test('erreur du fournisseur : message clair, et la question sans réponse sort de l\'historique', () async {
      container = make();
      scripts.add(() => Stream.error(const AiException(AiErrorKind.rateLimited, 'quota')));
      await container.read(agentProvider.notifier).send('Bonjour');

      final state = container.read(agentProvider);
      expect(state.busy, isFalse);
      expect(state.history, isEmpty);
      expect(state.items.last.kind, AgentItemKind.error);
      expect((state.items.last.failure as AgentProviderError).error.kind, AiErrorKind.rateLimited);
      expect(state.items.where((i) => i.kind == AgentItemKind.assistant), isEmpty, reason: 'pas de bulle vide');

      scripts.add(() => reply('Salut'));
      await container.read(agentProvider.notifier).send('Bonjour ?');
      expect(sent.last.length, 1, reason: 'pas deux questions à la suite');
    });

    test('arrêter : le texte reçu reste, et compte dans la suite de la conversation', () async {
      container = make();
      final controller = StreamController<AiEvent>();
      scripts.add(() => controller.stream);
      final sending = container.read(agentProvider.notifier).send('Explique');
      await pumpEventQueue();
      controller.add(const AiTextDelta('Ce programme fait'));
      await pumpEventQueue();

      await container.read(agentProvider.notifier).stop();
      await sending;

      final state = container.read(agentProvider);
      expect(state.busy, isFalse);
      expect(state.items.last.notice, AgentNotice.stopped);
      expect(state.history.last.role, AiRole.assistant);
      expect(state.history.last.text, 'Ce programme fait');
    });

    test('refus du fournisseur : signalé', () async {
      container = make();
      scripts.add(() => reply('', stop: AiStopReason.refusal));
      await container.read(agentProvider.notifier).send('?');
      expect(container.read(agentProvider).items.last.notice, AgentNotice.refused);
    });

    test('agent pas prêt : rien n\'est envoyé', () async {
      container = make(settings: const AiSettings(enabled: true, loaded: true));
      await container.read(agentProvider.notifier).send('Bonjour');
      expect(sent, isEmpty);
      expect(container.read(agentProvider).items.last.failure, isA<AgentNotReady>());
    });
  });

  group('panneau', () {
    test('blocs de code : découpés, y compris un bloc pas encore fermé', () {
      expect(MarkdownLite.split('Voici :\n```cpp\nint a;\n```\nFin.'), [
        (code: false, text: 'Voici :'),
        (code: true, text: 'int a;'),
        (code: false, text: 'Fin.'),
      ]);
      expect(MarkdownLite.split('Début\n```python\nprint(1)'), [
        (code: false, text: 'Début'),
        (code: true, text: 'print(1)'),
      ]);
    });

    late Directory storage;
    setUp(() => storage = Directory.systemTemp.createTempSync('nomad_agent_panel_'));
    tearDown(() => storage.deleteSync(recursive: true));

    Future<void> pumpPanel(WidgetTester tester, List<Override> overrides) async {
      await tester.pumpWidget(ProviderScope(
        overrides: [
          frenchLocale,
          serialTransportProvider.overrideWithValue(FakeSerialTransport()),
          storageRootProvider.overrideWith((ref) => storage),
          secretStoreProvider.overrideWithValue(MemorySecretStore()),
          ...overrides,
        ],
        child: const MaterialApp(
          locale: Locale('fr'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(body: AgentPanel()),
        ),
      ));
      await tester.pumpAndSettle();
    }

    testWidgets('agent désactivé : explique où l\'activer', (tester) async {
      await pumpPanel(tester, [aiSettingsProvider.overrideWith(() => FixedAiSettings(const AiSettings(loaded: true)))]);
      expect(find.text('L’agent IA n’est pas activé'), findsOneWidget);
      expect(find.text('Ouvrir les réglages'), findsOneWidget);
    });

    testWidgets('poser une question : réponse affichée, bloc de code copiable, jetons comptés', (tester) async {
      final scripts = <Stream<AiEvent> Function()>[() => reply('Remplace par :\n```cpp\nint x;\n```')];
      final sent = <List<AiMessage>>[];
      await pumpPanel(tester, [
        aiSettingsProvider.overrideWith(() => FixedAiSettings(readySettings)),
        aiClientFactoryProvider.overrideWithValue((config) => ScriptedAiClient(config, scripts, sent)),
        agentContextProvider.overrideWithValue(() async => blinkContext),
      ]);
      expect(find.text('Explique ce code'), findsOneWidget);

      await tester.enterText(find.byType(TextField), 'Que fait ce code ?');
      await tester.tap(find.byTooltip('Envoyer'));
      await tester.pumpAndSettle();

      expect(find.text('Que fait ce code ?'), findsOneWidget);
      expect(find.text('Joint : blink.ino · nice!nano v2.0 (nRF52840) · 1 erreur'), findsOneWidget);
      expect(find.text('int x;'), findsOneWidget);
      expect(find.byTooltip('Copier'), findsOneWidget);
      expect(find.text('100 jetons envoyés · 20 reçus'), findsOneWidget);
      expect(sent, hasLength(1));
    });
  });
}
