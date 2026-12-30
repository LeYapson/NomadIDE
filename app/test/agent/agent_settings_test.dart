import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:nomad_ai/nomad_ai.dart';
import 'package:nomad_hal/nomad_hal.dart';
import 'package:nomad_mcu/app/app.dart';
import 'package:nomad_mcu/app/providers.dart';
import 'package:nomad_mcu/features/agent/application/ai_settings.dart';
import 'package:nomad_mcu/features/agent/data/secret_store.dart';

import '../support/locale.dart';

/// Faux fournisseur : retient la configuration et répond à la liste des modèles.
class FakeAiClient implements AiClient {
  FakeAiClient(this.config, {this.models = const ['claude-opus-5-5', 'claude-sonnet-5-5'], this.error});

  @override
  final AiConfig config;
  final List<String> models;
  final AiException? error;

  @override
  Future<List<String>> listModels() async {
    if (error != null) throw error!;
    return models;
  }

  @override
  Stream<AiEvent> stream({required String system, required List<AiMessage> messages, List<AiTool> tools = const [], int maxTokens = 64000}) =>
      const Stream.empty();

  @override
  void close() {}
}

void main() {
  late Directory storage;
  late MemorySecretStore secrets;
  late List<AiConfig> requested;
  AiException? nextError;

  setUp(() {
    storage = Directory.systemTemp.createTempSync('nomad_ai_settings_');
    secrets = MemorySecretStore();
    requested = [];
    nextError = null;
  });
  tearDown(() => storage.deleteSync(recursive: true));

  List<Override> overrides() => [
        frenchLocale,
        serialTransportProvider.overrideWithValue(FakeSerialTransport()),
        storageRootProvider.overrideWith((ref) => storage),
        secretStoreProvider.overrideWithValue(secrets),
        aiClientFactoryProvider.overrideWithValue((config) {
          requested.add(config);
          return FakeAiClient(config, error: nextError);
        }),
      ];

  Map<String, Object?> settingsJson() {
    final file = File('${storage.path}/settings.json');
    return file.existsSync() ? jsonDecode(file.readAsStringSync()) as Map<String, Object?> : {};
  }

  group('réglages (données)', () {
    test('désactivé par défaut ; la clé va au coffre, jamais dans settings.json', () async {
      final container = ProviderContainer(overrides: overrides());
      addTearDown(container.dispose);
      container.listen(aiSettingsProvider, (_, __) {});
      await Future<void>.delayed(const Duration(milliseconds: 50));

      final initial = container.read(aiSettingsProvider);
      expect(initial.enabled, isFalse);
      expect(initial.ready, isFalse);
      expect(initial.effectiveModel, 'claude-opus-5-5');

      final controller = container.read(aiSettingsProvider.notifier);
      await controller.setEnabled(true);
      expect(await controller.setApiKey(' sk-ant-secret '), isTrue);
      await controller.setEffort(AiEffort.xhigh);

      expect(secrets.values, {'nomad.ai.key.anthropic': 'sk-ant-secret'});
      final saved = settingsJson();
      expect(jsonEncode(saved), isNot(contains('sk-ant-secret')));
      expect(saved['ai'], containsPair('enabled', true));
      expect(saved['ai'], containsPair('effort', 'xhigh'));

      final config = container.read(aiSettingsProvider).config!;
      expect(config.apiKey, 'sk-ant-secret');
      expect(config.baseUrl, 'https://api.anthropic.com');
      expect(config.effort, AiEffort.xhigh);
      expect(container.read(aiSettingsProvider).ready, isTrue);
    });

    test('relu au démarrage, avec la clé du coffre ; une clé par fournisseur', () async {
      File('${storage.path}/settings.json').writeAsStringSync(jsonEncode({
        'ai': {'enabled': true, 'provider': 'openai', 'baseUrl': 'https://api.mistral.ai/v1', 'model': 'mistral-large-latest'},
      }));
      secrets.values['nomad.ai.key.openai'] = 'mistral-key';
      secrets.values['nomad.ai.key.anthropic'] = 'anthropic-key';
      final container = ProviderContainer(overrides: overrides());
      addTearDown(container.dispose);
      container.listen(aiSettingsProvider, (_, __) {});
      await Future<void>.delayed(const Duration(milliseconds: 50));

      final s = container.read(aiSettingsProvider);
      expect(s.kind, AiProviderKind.openai);
      expect(s.apiKey, 'mistral-key');
      expect(s.config!.baseUrl, 'https://api.mistral.ai/v1');
      expect(s.config!.effort, isNull, reason: 'l\'effort ne concerne qu\'Anthropic');

      await container.read(aiSettingsProvider.notifier).setKind(AiProviderKind.anthropic);
      final back = container.read(aiSettingsProvider);
      expect(back.apiKey, 'anthropic-key');
      expect(back.effectiveBaseUrl, 'https://api.anthropic.com');
      expect(back.effectiveModel, 'claude-opus-5-5');
    });

    test('Ollama : pas de clé, données locales', () {
      const s = AiSettings(enabled: true, kind: AiProviderKind.ollama, model: 'qwen2.5-coder');
      expect(s.hasKey, isTrue);
      expect(s.isLocal, isTrue);
      expect(s.ready, isTrue);
      expect(const AiSettings(enabled: true, kind: AiProviderKind.ollama).ready, isFalse, reason: 'pas de modèle choisi');
    });
  });

  group('section des réglages', () {
    Future<void> openSettings(WidgetTester tester) async {
      await tester.pumpWidget(ProviderScope(overrides: overrides(), child: const NomadApp()));
      await tester.pumpAndSettle();
      final container = ProviderScope.containerOf(tester.element(find.byType(NomadApp)));
      // Les réglages et la clé se lisent sur le disque (vraies entrées-sorties, hors du temps simulé).
      container.listen(aiSettingsProvider, (_, __) {});
      for (var i = 0; i < 50 && !container.read(aiSettingsProvider).loaded; i++) {
        await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 20)));
      }
      await tester.pump();
      container.read(homeTabProvider.notifier).show(HomeTab.settings);
      await tester.pumpAndSettle();
      await tester.scrollUntilVisible(find.text('Activer l’agent IA'), 300, scrollable: find.byType(Scrollable).first);
      await tester.pumpAndSettle();
    }

    testWidgets('activer demande d\'abord de confirmer ce qui sera envoyé, et où', (tester) async {
      await openSettings(tester);
      expect(find.text('Clé d’API'), findsNothing, reason: 'les champs n\'apparaissent qu\'une fois activé');

      await tester.tap(find.text('Activer l’agent IA'));
      await tester.pumpAndSettle();
      expect(find.text('Activer l’agent IA ?'), findsOneWidget);
      expect(find.textContaining('api.anthropic.com'), findsOneWidget);

      await tester.tap(find.text('Annuler'));
      await tester.pumpAndSettle();
      expect(find.text('Clé d’API'), findsNothing);
      expect(requested, isEmpty, reason: 'rien n\'a été envoyé');

      await tester.tap(find.text('Activer l’agent IA'));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(FilledButton, 'Activer'));
      await tester.pumpAndSettle();
      expect(find.text('Clé d’API'), findsOneWidget);
      expect(requested, isEmpty, reason: 'activer n\'envoie rien non plus');
    });

    testWidgets('tester la clé : liste des modèles, ou message clair si elle est refusée', (tester) async {
      File('${storage.path}/settings.json').writeAsStringSync(jsonEncode({'ai': {'enabled': true}}));
      await openSettings(tester);

      await tester.scrollUntilVisible(find.text('Tester la clé'), 300, scrollable: find.byType(Scrollable).first);
      await tester.enterText(find.widgetWithText(TextField, 'Clé d’API'), 'sk-ant-1');
      await tester.pumpAndSettle();
      expect(secrets.values['nomad.ai.key.anthropic'], 'sk-ant-1');

      await tester.tap(find.text('Tester la clé'));
      await tester.pumpAndSettle();
      expect(find.text('Clé acceptée : 2 modèles disponibles.'), findsOneWidget);
      expect(requested.single.apiKey, 'sk-ant-1');

      nextError = const AiException(AiErrorKind.unauthorized, 'invalid x-api-key', statusCode: 401);
      await tester.tap(find.text('Tester la clé'));
      await tester.pumpAndSettle();
      expect(find.text('Clé refusée par le fournisseur.'), findsOneWidget);
    });
  });
}
