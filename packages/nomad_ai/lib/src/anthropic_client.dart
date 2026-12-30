import 'dart:async';
import 'dart:convert';

import 'client.dart';
import 'errors.dart';
import 'messages.dart';
import 'sse.dart';

/// API Messages d'Anthropic (`POST /v1/messages`), en flux SSE.
class AnthropicClient extends HttpAiClient {
  AnthropicClient(super.config, {super.httpClient});

  static const apiVersion = '2026-10-21';

  /// Modèles qui acceptent le repli côté serveur : si le modèle refuse une demande (classifieurs de sécurité),
  /// l'API la rejoue sur un autre modèle dans le même appel au lieu de s'arrêter.
  static const _fallbackModels = {'claude-fable-5-2', 'claude-fable-5-1', 'claude-opus-5-5', 'claude-opus-5', 'claude-sonnet-5-5'};
  static const _fallbackBeta = 'server-side-fallback-2026-07-01';

  bool get _usesFallback => _fallbackModels.contains(config.model);

  @override
  Map<String, String> headers() => {
        'x-api-key': config.apiKey,
        'anthropic-version': apiVersion,
        if (_usesFallback) 'anthropic-beta': _fallbackBeta,
      };

  @override
  Future<List<String>> listModels() async {
    final json = await getJson(config.endpoint('/v1/models?limit=1000'));
    final data = json['data'];
    if (data is! List) throw const AiException(AiErrorKind.protocol, 'liste des modèles illisible');
    return [for (final m in data) if (m is Map && m['id'] is String) m['id'] as String];
  }

  /// Corps de la requête (exposé pour les tests).
  Map<String, Object?> requestBody({
    required String system,
    required List<AiMessage> messages,
    required List<AiTool> tools,
    required int maxTokens,
  }) =>
      {
        'model': config.model,
        'max_tokens': maxTokens,
        'stream': true,
        if (system.isNotEmpty) 'system': system,
        'messages': [for (final m in messages) _message(m)],
        if (tools.isNotEmpty)
          'tools': [
            for (final t in tools)
              {
                'name': t.name,
                'description': t.description,
                'input_schema': t.inputSchema,
                // Les arguments (un fichier entier, par exemple) arrivent au fil de l'eau au lieu d'un bloc à la fin ;
                // en contrepartie l'API ne les valide plus : on les décode strictement nous-mêmes.
                'eager_input_streaming': true,
              },
          ],
        if (config.effort != null) 'output_config': {'effort': config.effort!.name},
        if (_usesFallback) 'fallbacks': 'default',
      };

  static Map<String, Object?> _message(AiMessage m) => {
        'role': m.role == AiRole.user ? 'user' : 'assistant',
        'content': [
          for (final b in m.blocks)
            switch (b) {
              AiText(:final text) => {'type': 'text', 'text': text},
              AiToolUse(:final id, :final name, :final input, :final rawInput) =>
                {'type': 'tool_use', 'id': id, 'name': name, 'input': input ?? {'INVALID_JSON': rawInput ?? ''}},
              AiToolResult(:final toolUseId, :final content, :final isError) =>
                {'type': 'tool_result', 'tool_use_id': toolUseId, 'content': content, if (isError) 'is_error': true},
              AiRawBlock(:final json) => json,
            },
        ],
      };

  @override
  Stream<AiEvent> stream({
    required String system,
    required List<AiMessage> messages,
    List<AiTool> tools = const [],
    int maxTokens = 64000,
  }) async* {
    final body = await postStream(
      config.endpoint('/v1/messages'),
      requestBody(system: system, messages: messages, tools: tools, maxTokens: maxTokens),
    );
    final turn = _Turn();
    await for (final sse in guardStream(parseSse(body))) {
      final Object? json;
      try {
        json = jsonDecode(sse.data);
      } on FormatException {
        throw const AiException(AiErrorKind.protocol, 'événement illisible');
      }
      if (json is! Map<String, Object?>) continue;
      final event = turn.apply(json);
      if (event != null) yield event;
      if (turn.done) break;
    }
    yield turn.finish();
  }
}

/// Reconstitue le message de l'assistant à partir des événements du flux.
class _Turn {
  final _blocks = <int, _BlockBuilder>{};
  var _stop = AiStopReason.other;
  var _input = 0;
  var _output = 0;
  String? _model;
  bool done = false;

  AiEvent? apply(Map<String, Object?> e) {
    switch (e['type']) {
      case 'message_start':
        final message = e['message'];
        if (message is Map) {
          _model = message['model'] as String?;
          _readUsage(message['usage']);
        }
      case 'content_block_start':
        final index = e['index'] as int? ?? _blocks.length;
        final block = Map<String, Object?>.from(e['content_block'] as Map? ?? const {});
        final builder = _blocks[index] = _BlockBuilder(block);
        if (builder.type == 'tool_use') {
          return AiToolUseStarted(id: block['id'] as String? ?? '', name: block['name'] as String? ?? '');
        }
      case 'content_block_delta':
        final builder = _blocks[e['index'] as int? ?? -1];
        final delta = e['delta'];
        if (builder == null || delta is! Map) return null;
        final text = builder.applyDelta(delta);
        if (text != null) return AiTextDelta(text);
      case 'message_delta':
        final delta = e['delta'];
        if (delta is Map) _stop = _stopReason(delta['stop_reason'] as String?);
        _readUsage(e['usage']);
      case 'message_stop':
        done = true;
      case 'error':
        final error = e['error'];
        final type = error is Map ? error['type'] as String? : null;
        final message = error is Map ? error['message'] as String? ?? '' : '';
        throw AiException(
          switch (type) {
            'overloaded_error' || 'api_error' => AiErrorKind.unavailable,
            'rate_limit_error' => AiErrorKind.rateLimited,
            'authentication_error' || 'permission_error' => AiErrorKind.unauthorized,
            'invalid_request_error' => AiErrorKind.badRequest,
            _ => AiErrorKind.protocol,
          },
          message,
        );
    }
    return null;
  }

  void _readUsage(Object? usage) {
    if (usage is! Map) return;
    final input = usage['input_tokens'];
    final output = usage['output_tokens'];
    // Les jetons lus depuis le cache sont facturés à part mais font partie de ce qui a été lu.
    final cached = (usage['cache_read_input_tokens'] as int? ?? 0) + (usage['cache_creation_input_tokens'] as int? ?? 0);
    if (input is int) _input = input + cached;
    if (output is int) _output = output;
  }

  static AiStopReason _stopReason(String? reason) => switch (reason) {
        'end_turn' || 'stop_sequence' => AiStopReason.endTurn,
        'tool_use' => AiStopReason.toolUse,
        'max_tokens' => AiStopReason.maxTokens,
        'refusal' => AiStopReason.refusal,
        _ => AiStopReason.other,
      };

  AiTurnDone finish() {
    final indexes = _blocks.keys.toList()..sort();
    return AiTurnDone(
      message: AiMessage(AiRole.assistant, [for (final i in indexes) _blocks[i]!.build()]),
      stopReason: _stop,
      usage: AiUsage(inputTokens: _input, outputTokens: _output),
      model: _model,
    );
  }
}

class _BlockBuilder {
  _BlockBuilder(this._json);

  final Map<String, Object?> _json;
  final _text = StringBuffer();
  final _partialJson = StringBuffer();

  String get type => _json['type'] as String? ?? '';

  /// Applique un morceau ; renvoie le texte à afficher s'il y en a.
  String? applyDelta(Map delta) {
    switch (delta['type']) {
      case 'text_delta':
        final text = delta['text'] as String? ?? '';
        _text.write(text);
        return text;
      case 'input_json_delta':
        _partialJson.write(delta['partial_json'] as String? ?? '');
      case 'thinking_delta':
        _json['thinking'] = '${_json['thinking'] ?? ''}${delta['thinking'] ?? ''}';
      case 'signature_delta':
        _json['signature'] = delta['signature'];
    }
    return null;
  }

  AiBlock build() {
    switch (type) {
      case 'text':
        return AiText('${_json['text'] ?? ''}$_text');
      case 'tool_use':
        final raw = _partialJson.toString();
        final input = raw.isEmpty && _json['input'] is Map ? Map<String, Object?>.from(_json['input'] as Map) : decodeToolInput(raw);
        return AiToolUse(
          id: _json['id'] as String? ?? '',
          name: _json['name'] as String? ?? '',
          input: input,
          rawInput: input == null ? raw : null,
        );
      default:
        // Raisonnement, bascule de repli… : renvoyé tel quel au tour suivant.
        return AiRawBlock(_json);
    }
  }
}
