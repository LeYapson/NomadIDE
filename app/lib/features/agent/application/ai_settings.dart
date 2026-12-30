import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nomad_ai/nomad_ai.dart';

import '../../../app/settings.dart';
import '../data/secret_store.dart';

/// Réglages de l'agent de code (J1). Désactivé par défaut : aucune requête ne part vers un fournisseur tant que
/// l'utilisateur ne l'a pas activé en connaissance de cause. La clé reste dans le coffre du système.
@immutable
class AiSettings {
  const AiSettings({
    this.enabled = false,
    this.kind = AiProviderKind.anthropic,
    String? baseUrl,
    String? model,
    this.effort = AiEffort.high,
    this.apiKey = '',
    this.loaded = false,
  })  : baseUrl = baseUrl ?? '',
        model = model ?? '';

  final bool enabled;
  final AiProviderKind kind;

  /// Vide : l'adresse par défaut du fournisseur.
  final String baseUrl;

  /// Vide : le modèle par défaut du fournisseur (s'il en a un).
  final String model;

  /// Anthropic seulement.
  final AiEffort effort;

  /// Lue dans le coffre du système, jamais écrite dans `settings.json`.
  final String apiKey;
  final bool loaded;

  String get effectiveBaseUrl => baseUrl.trim().isEmpty ? kind.defaultBaseUrl : baseUrl.trim();
  String get effectiveModel => model.trim().isEmpty ? kind.defaultModel : model.trim();

  /// Hôte qui recevra les données, affiché avant l'activation.
  String get host => Uri.tryParse(effectiveBaseUrl)?.host ?? effectiveBaseUrl;

  /// Le fournisseur est sur cet appareil : rien ne quitte l'ordinateur.
  bool get isLocal => const {'localhost', '127.0.0.1', '::1'}.contains(host);

  bool get hasKey => apiKey.isNotEmpty || !kind.needsKey;

  /// De quoi appeler le fournisseur (sans préjuger de l'activation).
  AiConfig? get config => hasKey && effectiveModel.isNotEmpty
      ? AiConfig(
          kind: kind,
          baseUrl: effectiveBaseUrl,
          model: effectiveModel,
          apiKey: apiKey,
          effort: kind == AiProviderKind.anthropic ? effort : null,
        )
      : null;

  /// L'agent peut être utilisé.
  bool get ready => enabled && config != null;

  AiSettings copyWith({
    bool? enabled,
    AiProviderKind? kind,
    String? baseUrl,
    String? model,
    AiEffort? effort,
    String? apiKey,
    bool? loaded,
  }) =>
      AiSettings(
        enabled: enabled ?? this.enabled,
        kind: kind ?? this.kind,
        baseUrl: baseUrl ?? this.baseUrl,
        model: model ?? this.model,
        effort: effort ?? this.effort,
        apiKey: apiKey ?? this.apiKey,
        loaded: loaded ?? this.loaded,
      );

  Map<String, Object?> toJson() => {
        'enabled': enabled,
        'provider': kind.name,
        'baseUrl': baseUrl,
        'model': model,
        'effort': effort.name,
      };

  factory AiSettings.fromJson(Object? json) {
    if (json is! Map) return const AiSettings(loaded: true);
    const d = AiSettings();
    return AiSettings(
      enabled: json['enabled'] == true,
      kind: AiProviderKind.values.where((k) => k.name == json['provider']).firstOrNull ?? d.kind,
      baseUrl: json['baseUrl'] is String ? json['baseUrl'] as String : '',
      model: json['model'] is String ? json['model'] as String : '',
      effort: AiEffort.values.where((e) => e.name == json['effort']).firstOrNull ?? d.effort,
      loaded: true,
    );
  }
}

final aiSettingsProvider = NotifierProvider<AiSettingsController, AiSettings>(AiSettingsController.new);

class AiSettingsController extends Notifier<AiSettings> {
  /// Une clé par fournisseur : passer de l'un à l'autre ne fait rien perdre.
  static String keyName(AiProviderKind kind) => 'nomad.ai.key.${kind.name}';

  @override
  AiSettings build() {
    Future.microtask(_load);
    return const AiSettings();
  }

  bool _changed = false;

  Future<void> _load() async {
    final json = await ref.read(settingsFileProvider).read();
    if (!ref.mounted || _changed) {
      if (ref.mounted) state = state.copyWith(loaded: true);
      return;
    }
    final loaded = AiSettings.fromJson(json['ai']);
    state = loaded.copyWith(apiKey: await _readKey(loaded.kind));
  }

  Future<String> _readKey(AiProviderKind kind) async {
    try {
      return await ref.read(secretStoreProvider).read(keyName(kind)) ?? '';
    } catch (_) {
      // Coffre indisponible (libsecret absent sous Linux…) : l'utilisateur ressaisira la clé.
      return '';
    }
  }

  Future<void> _save(AiSettings next) async {
    _changed = true;
    state = next;
    try {
      await ref.read(settingsFileProvider).update({'ai': next.toJson()});
    } catch (_) {
      // Pas de stockage : le réglage vaut pour cette session seulement.
    }
  }

  /// Activer n'est appelé qu'après la confirmation de ce qui sera envoyé (voir la section des réglages).
  Future<void> setEnabled(bool on) => _save(state.copyWith(enabled: on));

  /// Changer de fournisseur : son adresse et son modèle par défaut, et la clé qui lui est propre.
  Future<void> setKind(AiProviderKind kind) async {
    if (kind == state.kind) return;
    final key = await _readKey(kind);
    await _save(state.copyWith(kind: kind, baseUrl: '', model: '', apiKey: key));
  }

  Future<void> setBaseUrl(String url) => _save(state.copyWith(baseUrl: url.trim().replaceAll(RegExp(r'/+$'), '')));

  Future<void> setModel(String model) => _save(state.copyWith(model: model.trim()));

  Future<void> setEffort(AiEffort effort) => _save(state.copyWith(effort: effort));

  /// Enregistre la clé dans le coffre ; renvoie `false` si le coffre l'a refusée (elle vaut alors pour la session).
  Future<bool> setApiKey(String key) async {
    final clean = key.trim();
    state = state.copyWith(apiKey: clean);
    try {
      final store = ref.read(secretStoreProvider);
      if (clean.isEmpty) {
        await store.delete(keyName(state.kind));
      } else {
        await store.write(keyName(state.kind), clean);
      }
      return true;
    } catch (_) {
      return false;
    }
  }
}

/// Fabrique des clients : remplacée dans les tests par un faux fournisseur.
typedef AiClientFactory = AiClient Function(AiConfig config);

final aiClientFactoryProvider = Provider<AiClientFactory>((ref) => (config) => AiClient(config));
