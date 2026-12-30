import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/providers.dart';
import '../../../app/theme.dart';
import '../../../l10n/l10n.dart';
import '../../../ui/ui.dart';
import '../../compile/application/compile_controller.dart';
import '../application/agent_controller.dart';
import '../application/ai_settings.dart';
import 'agent_settings_section.dart' show aiErrorMessage;

/// Le panneau est ouvert à côté de l'éditeur (écran large).
final agentPanelOpenProvider = NotifierProvider<AgentPanelOpen, bool>(AgentPanelOpen.new);

class AgentPanelOpen extends Notifier<bool> {
  @override
  bool build() => false;

  void set(bool open) => state = open;
}

/// Largeur à partir de laquelle le panneau se place à côté de l'éditeur ; en dessous, il prend tout l'écran.
const double agentSidePanelBreakpoint = 1000;

/// Ouvre l'agent (à côté de l'éditeur, ou en plein écran sur un petit écran) et, si [prompt] est donné, l'envoie.
void openAgent(BuildContext context, WidgetRef ref, {String? prompt}) {
  ref.read(homeTabProvider.notifier).show(HomeTab.editor);
  if (MediaQuery.sizeOf(context).width >= agentSidePanelBreakpoint) {
    ref.read(agentPanelOpenProvider.notifier).set(true);
  } else {
    Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const AgentPage()));
  }
  if (prompt != null) ref.read(agentProvider.notifier).send(prompt);
}

/// L'agent en plein écran (téléphone).
class AgentPage extends StatelessWidget {
  const AgentPage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: Text(context.l10n.agentTitle), actions: const [_NewConversationButton()]),
        body: const SafeArea(child: AgentPanel(showHeader: false)),
      );
}

/// La conversation : messages, saisie, contexte joint.
class AgentPanel extends ConsumerStatefulWidget {
  const AgentPanel({super.key, this.showHeader = true, this.onClose});

  final bool showHeader;
  final VoidCallback? onClose;

  @override
  ConsumerState<AgentPanel> createState() => _AgentPanelState();
}

class _AgentPanelState extends ConsumerState<AgentPanel> {
  final _input = TextEditingController();
  final _scroll = ScrollController();
  final _focus = FocusNode();
  bool _withContext = true;

  @override
  void dispose() {
    _input.dispose();
    _scroll.dispose();
    _focus.dispose();
    super.dispose();
  }

  void _send([String? text]) {
    final value = (text ?? _input.text).trim();
    if (value.isEmpty) return;
    ref.read(agentProvider.notifier).send(value, withContext: _withContext);
    if (text == null) _input.clear();
    _focus.requestFocus();
  }

  void _scrollToEnd() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scroll.hasClients) _scroll.jumpTo(_scroll.position.maxScrollExtent);
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final settings = ref.watch(aiSettingsProvider);
    final agent = ref.watch(agentProvider);
    ref.listen(agentProvider.select((s) => (s.items.length, s.items.isEmpty ? 0 : s.items.last.text.length)), (_, __) => _scrollToEnd());

    final header = widget.showHeader
        ? Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 4, 8),
            child: Row(
              children: [
                Icon(Icons.auto_awesome_outlined, color: theme.colorScheme.primary),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Semantics(header: true, child: Text(l10n.agentTitle, style: theme.textTheme.titleMedium)),
                      if (settings.ready)
                        Text(agent.model ?? settings.effectiveModel, style: theme.textTheme.bodySmall, overflow: TextOverflow.ellipsis),
                    ],
                  ),
                ),
                const _NewConversationButton(),
                if (widget.onClose != null)
                  IconButton(tooltip: l10n.agentClose, onPressed: widget.onClose, icon: const Icon(Icons.close)),
              ],
            ),
          )
        : null;

    if (!settings.loaded) return const SizedBox.shrink();
    if (!settings.ready) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (header != null) header,
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(settings.enabled ? l10n.agentNotReadyTitle : l10n.agentDisabledTitle, style: theme.textTheme.titleSmall),
                const SizedBox(height: 8),
                Text(settings.enabled ? l10n.agentNotReadyBody : l10n.agentDisabledBody),
                const SizedBox(height: 12),
                FilledButton.tonalIcon(
                  onPressed: () {
                    ref.read(agentPanelOpenProvider.notifier).set(false);
                    if (Navigator.of(context).canPop()) Navigator.of(context).pop();
                    ref.read(homeTabProvider.notifier).show(HomeTab.settings);
                  },
                  icon: const Icon(Icons.settings_outlined),
                  label: Text(l10n.agentOpenSettings),
                ),
              ],
            ),
          ),
        ],
      );
    }

    final hasErrors = ref.watch(compileProvider.select((s) => s.errors.isNotEmpty));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (header != null) header,
        if (header != null) const Divider(height: 1),
        Expanded(
          child: agent.items.isEmpty
              ? _EmptyConversation(onSuggestion: _send, hasErrors: hasErrors)
              : ListView.builder(
                  controller: _scroll,
                  padding: const EdgeInsets.all(12),
                  itemCount: agent.items.length,
                  itemBuilder: (context, i) => _ItemView(item: agent.items[i]),
                ),
        ),
        if (agent.usage.inputTokens + agent.usage.outputTokens > 0)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Text(
              l10n.agentTokens(agent.usage.inputTokens, agent.usage.outputTokens),
              style: theme.textTheme.bodySmall,
              textAlign: TextAlign.end,
            ),
          ),
        const Divider(height: 1),
        Padding(
          padding: const EdgeInsets.fromLTRB(8, 4, 8, 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: FilterChip(
                  avatar: const Icon(Icons.attach_file, size: 18),
                  label: Text(l10n.agentWithContext),
                  selected: _withContext,
                  showCheckmark: false,
                  onSelected: (v) => setState(() => _withContext = v),
                ),
              ),
              const SizedBox(height: 4),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: CallbackShortcuts(
                      // Entrée envoie (sur ordinateur) ; Maj+Entrée va à la ligne.
                      bindings: {const SingleActivator(LogicalKeyboardKey.enter): () => agent.busy ? null : _send()},
                      child: TextField(
                        controller: _input,
                        focusNode: _focus,
                        minLines: 1,
                        maxLines: 6,
                        textInputAction: TextInputAction.newline,
                        decoration: InputDecoration(
                          hintText: l10n.agentInputHint,
                          border: const OutlineInputBorder(),
                          isDense: true,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 4),
                  if (agent.busy)
                    IconButton.filledTonal(
                      tooltip: l10n.agentStop,
                      onPressed: ref.read(agentProvider.notifier).stop,
                      icon: const Icon(Icons.stop),
                    )
                  else
                    IconButton.filled(tooltip: l10n.agentSend, onPressed: () => _send(), icon: const Icon(Icons.send)),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _NewConversationButton extends ConsumerWidget {
  const _NewConversationButton();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final empty = ref.watch(agentProvider.select((s) => s.items.isEmpty));
    return IconButton(
      tooltip: context.l10n.agentNew,
      onPressed: empty ? null : ref.read(agentProvider.notifier).clear,
      icon: const Icon(Icons.add_comment_outlined),
    );
  }
}

class _EmptyConversation extends StatelessWidget {
  const _EmptyConversation({required this.onSuggestion, required this.hasErrors});

  final ValueChanged<String> onSuggestion;
  final bool hasErrors;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(l10n.agentEmpty, style: Theme.of(context).textTheme.bodyMedium),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            ActionChip(label: Text(l10n.agentSuggestExplain), onPressed: () => onSuggestion(l10n.agentSuggestExplain)),
            if (hasErrors) ActionChip(label: Text(l10n.agentSuggestFix), onPressed: () => onSuggestion(l10n.agentExplainErrorPrompt)),
          ],
        ),
      ],
    );
  }
}

class _ItemView extends StatelessWidget {
  const _ItemView({required this.item});

  final AgentItem item;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    switch (item.kind) {
      case AgentItemKind.user:
        final summary = item.contextSummary;
        final attached = summary == null
            ? null
            : [
                if (summary.file != null) summary.file!,
                if (summary.board != null) summary.board!,
                if (summary.errors > 0) l10n.agentErrorCount(summary.errors),
              ].join(' · ');
        return Align(
          alignment: AlignmentDirectional.centerEnd,
          child: Container(
            margin: const EdgeInsetsDirectional.only(start: 32, bottom: 12),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(color: scheme.primaryContainer, borderRadius: BorderRadius.circular(12)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                SelectableText(item.text, style: TextStyle(color: scheme.onPrimaryContainer)),
                if (attached != null && attached.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(l10n.agentAttached(attached),
                        style: theme.textTheme.bodySmall?.copyWith(color: scheme.onPrimaryContainer)),
                  ),
              ],
            ),
          ),
        );
      case AgentItemKind.assistant:
        return Padding(
          padding: const EdgeInsetsDirectional.only(end: 16, bottom: 12),
          child: item.text.isEmpty && item.streaming
              ? Semantics(
                  liveRegion: true,
                  child: Row(children: [
                    const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2)),
                    const SizedBox(width: 8),
                    Text(l10n.agentThinking, style: theme.textTheme.bodySmall),
                  ]),
                )
              : MarkdownLite(text: item.text),
        );
      case AgentItemKind.notice:
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Text(
            switch (item.notice!) {
              AgentNotice.stopped => l10n.agentStopped,
              AgentNotice.refused => l10n.agentRefused,
              AgentNotice.truncated => l10n.agentTruncated,
            },
            style: theme.textTheme.bodySmall?.copyWith(fontStyle: FontStyle.italic),
          ),
        );
      case AgentItemKind.error:
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: StatusBanner(
            kind: StatusKind.error,
            message: switch (item.failure!) {
              AgentNotReady() => l10n.agentNotReadyBody,
              AgentProviderError(:final error) => aiErrorMessage(l10n, error),
            },
          ),
        );
    }
  }
}

/// Texte de l'agent : paragraphes et blocs de code (```), chaque bloc avec son bouton « Copier ».
/// Le reste du Markdown (gras, listes) est lisible tel quel.
class MarkdownLite extends StatelessWidget {
  const MarkdownLite({super.key, required this.text});

  final String text;

  /// Découpe en morceaux de texte et de code ; un bloc pas encore fermé (réponse en cours) compte comme du code.
  static List<({bool code, String text})> split(String text) {
    final parts = <({bool code, String text})>[];
    final fence = RegExp(r'^```[^\n]*\n?', multiLine: true);
    var rest = text;
    while (true) {
      final open = fence.firstMatch(rest);
      if (open == null) break;
      if (open.start > 0) parts.add((code: false, text: rest.substring(0, open.start)));
      final afterOpen = rest.substring(open.end);
      final close = fence.firstMatch(afterOpen);
      if (close == null) {
        parts.add((code: true, text: afterOpen));
        rest = '';
        break;
      }
      parts.add((code: true, text: afterOpen.substring(0, close.start)));
      rest = afterOpen.substring(close.end);
    }
    if (rest.isNotEmpty) parts.add((code: false, text: rest));
    return [for (final p in parts) if (p.text.trim().isNotEmpty) (code: p.code, text: p.text.trimRight())];
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final part in split(text))
          if (!part.code)
            Padding(padding: const EdgeInsets.only(bottom: 6), child: SelectableText(part.text.trim()))
          else
            Container(
              margin: const EdgeInsets.only(bottom: 6),
              decoration: BoxDecoration(
                color: scheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Stack(
                children: [
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.fromLTRB(12, 10, 44, 10),
                    child: SelectableText(part.text, style: monoTextStyle.copyWith(fontSize: 13, color: scheme.onSurface)),
                  ),
                  PositionedDirectional(
                    top: 0,
                    end: 0,
                    child: IconButton(
                      tooltip: context.l10n.agentCopy,
                      icon: const Icon(Icons.copy, size: 18),
                      onPressed: () {
                        Clipboard.setData(ClipboardData(text: part.text));
                        ScaffoldMessenger.maybeOf(context)?.showSnackBar(SnackBar(content: Text(context.l10n.agentCopied)));
                      },
                    ),
                  ),
                ],
              ),
            ),
      ],
    );
  }
}
