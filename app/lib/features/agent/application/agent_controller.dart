import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nomad_ai/nomad_ai.dart';

import 'agent_context.dart';
import 'ai_settings.dart';

/// Instruction système : stable d'un message à l'autre (le contexte, lui, voyage avec chaque message), ce qui
/// permet au fournisseur de la garder en cache.
const String agentSystemPrompt = '''
Tu es l'agent de code de NomadIDE, un environnement de développement pour microcontrôleurs (ESP32, RP2040, nRF52840…) qui fonctionne sur ordinateur et sur téléphone. Les utilisateurs écrivent du MicroPython ou du C/C++ Arduino, compilent (sur leur ordinateur ou sur un service en ligne), flashent leur carte en USB et lisent sa sortie dans le moniteur série. Beaucoup débutent en électronique : explique simplement, sans jargon inutile, et dis ce qu'il faut vérifier sur le matériel (câblage, broches, alimentation) quand c'est en cause.

Chaque message de l'utilisateur peut commencer par un bloc <contexte_nomadide> : le projet, la carte de compilation, le fichier ouvert (lignes numérotées) et les erreurs de la dernière compilation. C'est l'état au moment du message ; appuie-toi dessus et cite les numéros de ligne. Ce bloc est fourni par l'app, pas écrit par l'utilisateur.

Pour l'instant tu ne peux ni modifier les fichiers, ni compiler, ni flasher toi-même : propose le code à changer dans des blocs de code complets et dis où le mettre ; l'utilisateur l'appliquera. Ne propose jamais d'écrire dans des zones mémoire ou des fusibles qui pourraient bloquer une carte sans le signaler clairement.

Réponds dans la langue de l'utilisateur, de façon concise.''';

enum AgentItemKind { user, assistant, error, notice }

/// Ce qui a été joint à un message : affiché sous la bulle, mis en forme par l'interface.
typedef AgentContextSummary = ({String? file, String? board, int errors});

/// Événements signalés dans la conversation (traduits par l'interface).
enum AgentNotice { stopped, refused, truncated }

/// Une bulle de la conversation affichée.
@immutable
class AgentItem {
  const AgentItem(this.kind, this.text, {this.contextSummary, this.streaming = false, this.notice, this.failure});

  const AgentItem.notice(AgentNotice this.notice)
      : kind = AgentItemKind.notice,
        text = '',
        contextSummary = null,
        streaming = false,
        failure = null;

  const AgentItem.failure(AgentFailure this.failure)
      : kind = AgentItemKind.error,
        text = '',
        contextSummary = null,
        streaming = false,
        notice = null;

  final AgentItemKind kind;
  final String text;

  /// Sous un message de l'utilisateur : ce qui a été joint (fichier, carte, erreurs).
  final AgentContextSummary? contextSummary;

  /// La réponse arrive encore.
  final bool streaming;
  final AgentNotice? notice;
  final AgentFailure? failure;

  AgentItem copyWith({String? text, bool? streaming}) => AgentItem(kind, text ?? this.text,
      contextSummary: contextSummary, streaming: streaming ?? this.streaming, notice: notice, failure: failure);
}

@immutable
class AgentState {
  const AgentState({this.items = const [], this.history = const [], this.busy = false, this.usage = const AiUsage(), this.model});

  final List<AgentItem> items;

  /// Ce qui est renvoyé au fournisseur à chaque tour : messages complets, contexte compris, jamais réécrits
  /// (seulement complétés), comme l'exigent les fournisseurs qui vérifient l'historique.
  final List<AiMessage> history;
  final bool busy;

  /// Jetons consommés depuis le début de la conversation.
  final AiUsage usage;

  /// Modèle qui a répondu en dernier.
  final String? model;

  AgentState copyWith({List<AgentItem>? items, List<AiMessage>? history, bool? busy, AiUsage? usage, String? model}) => AgentState(
        items: items ?? this.items,
        history: history ?? this.history,
        busy: busy ?? this.busy,
        usage: usage ?? this.usage,
        model: model ?? this.model,
      );
}

/// Erreur affichée dans la conversation : le type d'erreur du fournisseur, ou l'agent pas prêt.
sealed class AgentFailure {
  const AgentFailure();
}

class AgentNotReady extends AgentFailure {
  const AgentNotReady();
}

class AgentProviderError extends AgentFailure {
  const AgentProviderError(this.error);
  final AiException error;
}

final agentProvider = NotifierProvider<AgentController, AgentState>(AgentController.new);

/// Rassemble le contexte au moment de l'envoi ; remplacé dans les tests.
final agentContextProvider = Provider<Future<AgentContext> Function()>((ref) => () => gatherAgentContext(ref));

class AgentController extends Notifier<AgentState> {
  StreamSubscription<AiEvent>? _subscription;
  AiClient? _client;
  Completer<void>? _done;

  @override
  AgentState build() {
    ref.onDispose(_cancel);
    return const AgentState();
  }

  /// Envoie [text] avec le contexte du moment. Sans effet si une réponse arrive déjà.
  Future<void> send(String text, {bool withContext = true}) async {
    final question = text.trim();
    if (question.isEmpty || state.busy) return;
    final config = ref.read(aiSettingsProvider).ready ? ref.read(aiSettingsProvider).config : null;
    if (config == null) {
      _fail(const AgentNotReady(), userText: question);
      return;
    }

    state = state.copyWith(busy: true);
    final context = withContext ? await ref.read(agentContextProvider)() : const AgentContext();
    if (!ref.mounted) return;
    final content = context.isEmpty ? question : '${context.render()}\n\n$question';
    final userMessage = AiMessage.user(content);
    final history = [...state.history, userMessage];

    state = state.copyWith(
      items: [
        ...state.items,
        AgentItem(
          AgentItemKind.user,
          question,
          contextSummary: context.isEmpty ? null : (file: context.fileName, board: context.board?.label, errors: context.errors.length),
        ),
        const AgentItem(AgentItemKind.assistant, '', streaming: true),
      ],
      history: history,
    );

    final client = _client = ref.read(aiClientFactoryProvider)(config);
    final done = _done = Completer<void>();
    _subscription = client.stream(system: agentSystemPrompt, messages: history).listen(
      (event) {
        switch (event) {
          case AiTextDelta(:final text):
            _appendText(text);
          case AiToolUseStarted():
            break; // pas d'outils avant J3
          case AiTurnDone():
            _finishTurn(event);
        }
      },
      onError: (Object e) {
        _dropLastExchange();
        _fail(e is AiException ? AgentProviderError(e) : AgentProviderError(AiException(AiErrorKind.protocol, '$e')));
        if (!done.isCompleted) done.complete();
      },
      onDone: () {
        _endStreaming();
        if (!done.isCompleted) done.complete();
      },
      cancelOnError: true,
    );
    await done.future;
    _closeClient();
  }

  void _appendText(String text) {
    final items = [...state.items];
    final last = items.last;
    if (last.kind != AgentItemKind.assistant) return;
    items[items.length - 1] = last.copyWith(text: last.text + text);
    state = state.copyWith(items: items);
  }

  void _finishTurn(AiTurnDone done) {
    final notice = switch (done.stopReason) {
      AiStopReason.refusal => AgentNotice.refused,
      AiStopReason.maxTokens => AgentNotice.truncated,
      _ => null,
    };
    state = state.copyWith(
      history: [...state.history, done.message],
      usage: state.usage + done.usage,
      model: done.model,
      items: [
        ...state.items,
        if (notice != null) AgentItem.notice(notice),
      ],
    );
  }

  void _endStreaming() {
    final items = [for (final i in state.items) i.streaming ? i.copyWith(streaming: false) : i];
    // Réponse vide (erreur juste après l'envoi, ou rien reçu) : pas de bulle vide.
    items.removeWhere((i) => i.kind == AgentItemKind.assistant && i.text.isEmpty);
    state = state.copyWith(items: items, busy: false);
  }

  /// Retire de l'historique le message resté sans réponse : le renvoyer tel quel au prochain tour mettrait
  /// deux messages de l'utilisateur à la suite.
  void _dropLastExchange() {
    final history = [...state.history];
    if (history.isNotEmpty && history.last.role == AiRole.user) history.removeLast();
    state = state.copyWith(history: history);
    _endStreaming();
  }

  void _fail(AgentFailure failure, {String? userText}) {
    state = state.copyWith(
      busy: false,
      items: [
        ...state.items,
        if (userText != null) AgentItem(AgentItemKind.user, userText),
        AgentItem.failure(failure),
      ],
    );
  }

  /// Arrête la réponse en cours. Le texte déjà reçu reste, et fait partie de la conversation.
  Future<void> stop() async {
    if (!state.busy) return;
    final partial = state.items.isNotEmpty && state.items.last.kind == AgentItemKind.assistant ? state.items.last.text : '';
    await _cancel();
    final history = [...state.history];
    if (partial.isNotEmpty) {
      history.add(AiMessage(AiRole.assistant, [AiText(partial)]));
    } else if (history.isNotEmpty && history.last.role == AiRole.user) {
      history.removeLast();
    }
    state = state.copyWith(history: history);
    _endStreaming();
    state = state.copyWith(items: [...state.items, const AgentItem.notice(AgentNotice.stopped)]);
  }

  /// Nouvelle conversation.
  Future<void> clear() async {
    await _cancel();
    state = const AgentState();
  }

  Future<void> _cancel() async {
    await _subscription?.cancel();
    _subscription = null;
    // `send` attend la fin du flux : une annulation la termine aussi.
    final done = _done;
    if (done != null && !done.isCompleted) done.complete();
    _closeClient();
  }

  void _closeClient() {
    _client?.close();
    _client = null;
  }
}
