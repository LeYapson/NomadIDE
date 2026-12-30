import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nomad_ai/nomad_ai.dart';

import '../../../l10n/l10n.dart';
import '../../../ui/ui.dart';
import '../application/ai_settings.dart';

/// Message lisible pour une erreur d'un fournisseur d'IA.
String aiErrorMessage(AppLocalizations l10n, AiException e) => switch (e.kind) {
      AiErrorKind.unauthorized => l10n.aiErrUnauthorized,
      AiErrorKind.notFound => l10n.aiErrNotFound,
      AiErrorKind.rateLimited => l10n.aiErrRateLimited,
      AiErrorKind.billing => l10n.aiErrBilling(e.message),
      AiErrorKind.unavailable => l10n.aiErrUnavailable,
      AiErrorKind.badRequest => l10n.aiErrBadRequest(e.message),
      AiErrorKind.network => l10n.aiErrNetwork,
      AiErrorKind.protocol => l10n.aiErrProtocol(e.message),
    };

String aiProviderLabel(AppLocalizations l10n, AiProviderKind kind) => switch (kind) {
      AiProviderKind.anthropic => l10n.aiProviderAnthropic,
      AiProviderKind.openai => l10n.aiProviderOpenai,
      AiProviderKind.ollama => l10n.aiProviderOllama,
    };

String aiEffortLabel(AppLocalizations l10n, AiEffort effort) => switch (effort) {
      AiEffort.low => l10n.aiEffortLow,
      AiEffort.medium => l10n.aiEffortMedium,
      AiEffort.high => l10n.aiEffortHigh,
      AiEffort.xhigh => l10n.aiEffortXhigh,
      AiEffort.max => l10n.aiEffortMax,
    };

/// Section « Agent IA » des réglages (J1) : activation après confirmation, fournisseur, clé, modèle.
class AgentSettingsSection extends ConsumerStatefulWidget {
  const AgentSettingsSection({super.key});

  @override
  ConsumerState<AgentSettingsSection> createState() => _AgentSettingsSectionState();
}

class _AgentSettingsSectionState extends ConsumerState<AgentSettingsSection> {
  final _baseUrl = TextEditingController();
  final _key = TextEditingController();
  final _model = TextEditingController();
  bool _showKey = false;
  bool _testing = false;
  String? _result;
  bool _resultOk = false;
  List<String> _models = const [];

  @override
  void initState() {
    super.initState();
    _fill(ref.read(aiSettingsProvider));
    // Saisie libre du modèle : enregistrée à chaque changement (un modèle absent de la liste reste possible).
    _model.addListener(() {
      if (_model.text.trim() != ref.read(aiSettingsProvider).model) {
        ref.read(aiSettingsProvider.notifier).setModel(_model.text);
      }
    });
    // Lecture asynchrone des réglages et de la clé : on remplit les champs une fois prêts, et au changement
    // de fournisseur (chacun a son adresse, sa clé et ses modèles).
    ref.listenManual(aiSettingsProvider, (previous, next) {
      if (previous?.loaded != next.loaded || previous?.kind != next.kind) {
        _fill(next);
        setState(() {
          _models = const [];
          _result = null;
        });
      }
    });
  }

  void _fill(AiSettings s) {
    _baseUrl.text = s.baseUrl;
    _key.text = s.apiKey;
    _model.text = s.model;
  }

  @override
  void dispose() {
    _baseUrl.dispose();
    _key.dispose();
    _model.dispose();
    super.dispose();
  }

  Future<void> _toggle(bool on) async {
    final controller = ref.read(aiSettingsProvider.notifier);
    if (!on) return controller.setEnabled(false);
    final settings = ref.read(aiSettingsProvider);
    final l10n = context.l10n;
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.aiConsentTitle),
        content: Text(settings.isLocal ? l10n.aiConsentLocal(settings.host) : l10n.aiConsentBody(settings.host)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: Text(l10n.commonCancel)),
          FilledButton(onPressed: () => Navigator.pop(context, true), child: Text(l10n.aiConsentConfirm)),
        ],
      ),
    );
    if (ok == true) await controller.setEnabled(true);
  }

  Future<void> _test() async {
    final l10n = context.l10n;
    final settings = ref.read(aiSettingsProvider);
    setState(() {
      _testing = true;
      _result = null;
    });
    String message;
    var ok = false;
    var models = const <String>[];
    // La liste des modèles ne consomme pas de jetons : c'est le test de la clé.
    final client = ref.read(aiClientFactoryProvider)(AiConfig(
      kind: settings.kind,
      baseUrl: settings.effectiveBaseUrl,
      model: settings.effectiveModel,
      apiKey: settings.apiKey,
    ));
    try {
      models = await client.listModels();
      message = l10n.aiTestOk(models.length);
      ok = true;
    } on AiException catch (e) {
      message = aiErrorMessage(l10n, e);
    } finally {
      client.close();
    }
    if (!mounted) return;
    setState(() {
      _testing = false;
      _result = message;
      _resultOk = ok;
      _models = models;
    });
  }

  Future<void> _saveKey(String value) async {
    final stored = await ref.read(aiSettingsProvider.notifier).setApiKey(value);
    if (!mounted) return;
    setState(() {
      _result = stored ? null : context.l10n.aiKeyNotStored;
      _resultOk = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final settings = ref.watch(aiSettingsProvider);
    final controller = ref.read(aiSettingsProvider.notifier);
    final kind = settings.kind;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          child: Text(l10n.aiHint, style: Theme.of(context).textTheme.bodyMedium),
        ),
        SwitchListTile(
          title: Text(l10n.aiEnable),
          subtitle: Text(l10n.aiEnableHint),
          value: settings.enabled,
          onChanged: settings.loaded ? _toggle : null,
        ),
        if (settings.enabled)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                DropdownButtonFormField<AiProviderKind>(
                  initialValue: kind,
                  isExpanded: true,
                  decoration: InputDecoration(labelText: l10n.aiProvider, border: const OutlineInputBorder()),
                  items: [
                    for (final k in AiProviderKind.values)
                      DropdownMenuItem(value: k, child: Text(aiProviderLabel(l10n, k), overflow: TextOverflow.ellipsis)),
                  ],
                  onChanged: (k) {
                    if (k != null) controller.setKind(k);
                  },
                ),
                if (kind != AiProviderKind.anthropic) ...[
                  const SizedBox(height: 12),
                  TextField(
                    key: ValueKey('baseUrl-${kind.name}'),
                    controller: _baseUrl,
                    keyboardType: TextInputType.url,
                    autocorrect: false,
                    decoration: InputDecoration(
                      labelText: l10n.aiBaseUrl,
                      hintText: kind.defaultBaseUrl,
                      border: const OutlineInputBorder(),
                    ),
                    onChanged: (value) {
                      setState(() => _result = null);
                      controller.setBaseUrl(value);
                    },
                  ),
                ],
                if (kind.needsKey) ...[
                  const SizedBox(height: 12),
                  TextField(
                    key: ValueKey('key-${kind.name}'),
                    controller: _key,
                    obscureText: !_showKey,
                    autocorrect: false,
                    enableSuggestions: false,
                    decoration: InputDecoration(
                      labelText: l10n.aiKey,
                      helperText: settings.apiKey.isEmpty ? null : l10n.aiKeyStored,
                      border: const OutlineInputBorder(),
                      suffixIcon: IconButton(
                        tooltip: _showKey ? l10n.aiKeyHide : l10n.aiKeyShow,
                        onPressed: () => setState(() => _showKey = !_showKey),
                        icon: Icon(_showKey ? Icons.visibility_off_outlined : Icons.visibility_outlined),
                      ),
                    ),
                    onChanged: _saveKey,
                  ),
                ],
                const SizedBox(height: 12),
                _ModelField(
                  key: ValueKey('model-${kind.name}'),
                  controller: _model,
                  models: _models,
                  hint: kind.defaultModel.isEmpty ? l10n.aiModelHint : kind.defaultModel,
                ),
                if (kind == AiProviderKind.anthropic) ...[
                  const SizedBox(height: 12),
                  DropdownButtonFormField<AiEffort>(
                    initialValue: settings.effort,
                    isExpanded: true,
                    decoration: InputDecoration(
                      labelText: l10n.aiEffort,
                      helperText: l10n.aiEffortHint,
                      helperMaxLines: 3,
                      border: const OutlineInputBorder(),
                    ),
                    items: [for (final e in AiEffort.values) DropdownMenuItem(value: e, child: Text(aiEffortLabel(l10n, e)))],
                    onChanged: (e) {
                      if (e != null) controller.setEffort(e);
                    },
                  ),
                ],
                const SizedBox(height: 12),
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: OutlinedButton.icon(
                    onPressed: _testing || !settings.hasKey ? null : _test,
                    icon: _testing
                        ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2))
                        : const Icon(Icons.key_outlined),
                    label: Text(_testing ? l10n.aiTesting : l10n.aiTest),
                  ),
                ),
                if (_result != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: StatusBanner(message: _result!, kind: _resultOk ? StatusKind.success : StatusKind.error),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}

/// Champ du modèle : saisie libre, avec la liste du fournisseur une fois la clé testée.
class _ModelField extends StatelessWidget {
  const _ModelField({super.key, required this.controller, required this.models, required this.hint});

  final TextEditingController controller;
  final List<String> models;
  final String hint;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return LayoutBuilder(
      builder: (context, constraints) => DropdownMenu<String>(
        controller: controller,
        width: constraints.maxWidth,
        enableFilter: models.isNotEmpty,
        requestFocusOnTap: true,
        label: Text(l10n.aiModel),
        hintText: hint,
        dropdownMenuEntries: [for (final m in models) DropdownMenuEntry(value: m, label: m)],
        // Choisir dans la liste remplit le champ : l'écouteur du contrôleur l'enregistre.
        inputDecorationTheme: const InputDecorationTheme(border: OutlineInputBorder()),
      ),
    );
  }
}
