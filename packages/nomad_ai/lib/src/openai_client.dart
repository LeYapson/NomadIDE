import 'dart:async';
import 'dart:convert';

import 'client.dart';
import 'errors.dart';
import 'messages.dart';
import 'sse.dart';

/// API « Chat Completions » d'OpenAI et toutes celles qui l'imitent (Mistral, OpenRouter, LM Studio, Ollama).
/// On se limite au tronc commun : messages, outils (`tools` / `tool_calls`), flux SSE terminé par `[DONE]`.
class OpenAiClient extends HttpAiClient {
  OpenAiClient(super.config, {super.httpClient});

  @override
  Map<String, String> headers() => {if (config.apiKey.isNotEmpty) 'authorization': 'Bearer ${config.apiKey}'};

  @override
  Future<List<String>> listModels() async {
    final json = await getJson(config.endpoint('/models'));
    final data = json['data'];
    if (data is! List) throw const AiException(AiErrorKind.protocol, 'liste des modèles illisible');
    return [for (final m in data) if (m is Map && m['id'] is String) m['id'] as String]..sort();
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
        'stream': true,
        'max_tokens': maxTokens,
        'messages': [
          if (system.isNotEmpty) {'role': 'system', 'content': system},
          for (final m in messages) ..._messages(m),
        ],
        if (tools.isNotEmpty)
          'tools': [
            for (final t in tools)
              {
                'type': 'function',
                'function': {'name': t.name, 'description': t.description, 'parameters': t.inputSchema},
              },
          ],
      };

  /// Un message neutre peut devenir plusieurs messages OpenAI : chaque résultat d'outil est un message `tool`.
  static List<Map<String, Object?>> _messages(AiMessage m) {
    if (m.role == AiRole.assistant) {
      final calls = m.toolUses;
      final text = m.text;
      return [
        {
          'role': 'assistant',
          'content': text.isEmpty ? null : text,
          if (calls.isNotEmpty)
            'tool_calls': [
              for (final c in calls)
                {
                  'id': c.id,
                  'type': 'function',
                  'function': {'name': c.name, 'arguments': c.input != null ? jsonEncode(c.input) : c.rawInput ?? '{}'},
                },
            ],
        },
      ];
    }
    final text = m.text;
    return [
      for (final r in m.blocks.whereType<AiToolResult>())
        {'role': 'tool', 'tool_call_id': r.toolUseId, 'content': r.isError ? 'ERREUR : ${r.content}' : r.content},
      if (text.isNotEmpty) {'role': 'user', 'content': text},
    ];
  }

  @override
  Stream<AiEvent> stream({
    required String system,
    required List<AiMessage> messages,
    List<AiTool> tools = const [],
    int maxTokens = 64000,
  }) async* {
    final body = await postStream(
      config.endpoint('/chat/completions'),
      requestBody(system: system, messages: messages, tools: tools, maxTokens: maxTokens),
    );
    final text = StringBuffer();
    final calls = <int, _CallBuilder>{};
    var stop = AiStopReason.other;
    var usage = const AiUsage();
    String? model;

    await for (final sse in guardStream(parseSse(body))) {
      if (sse.data.trim() == '[DONE]') break;
      final Object? json;
      try {
        json = jsonDecode(sse.data);
      } on FormatException {
        throw const AiException(AiErrorKind.protocol, 'événement illisible');
      }
      if (json is! Map<String, Object?>) continue;
      if (json['error'] != null) throw AiException.fromResponse(500, sse.data);
      model ??= json['model'] as String?;
      final u = json['usage'];
      if (u is Map) {
        usage = AiUsage(inputTokens: u['prompt_tokens'] as int? ?? 0, outputTokens: u['completion_tokens'] as int? ?? 0);
      }
      final choices = json['choices'];
      if (choices is! List || choices.isEmpty || choices.first is! Map) continue;
      final choice = choices.first as Map;
      final delta = choice['delta'];
      if (delta is Map) {
        final content = delta['content'];
        if (content is String && content.isNotEmpty) {
          text.write(content);
          yield AiTextDelta(content);
        }
        final toolCalls = delta['tool_calls'];
        if (toolCalls is List) {
          for (final (position, call) in toolCalls.indexed) {
            if (call is! Map) continue;
            final index = call['index'] as int? ?? position;
            final isNew = !calls.containsKey(index);
            final builder = calls.putIfAbsent(index, _CallBuilder.new);
            builder.apply(call);
            if (isNew) yield AiToolUseStarted(id: builder.id, name: builder.name);
          }
        }
      }
      final finish = choice['finish_reason'];
      if (finish is String) {
        stop = switch (finish) {
          'stop' => AiStopReason.endTurn,
          'tool_calls' || 'function_call' => AiStopReason.toolUse,
          'length' => AiStopReason.maxTokens,
          'content_filter' => AiStopReason.refusal,
          _ => AiStopReason.other,
        };
      }
    }

    // Certains serveurs terminent par « stop » alors qu'ils ont demandé des outils.
    if (calls.isNotEmpty && stop == AiStopReason.endTurn) stop = AiStopReason.toolUse;
    final indexes = calls.keys.toList()..sort();
    yield AiTurnDone(
      message: AiMessage(AiRole.assistant, [
        if (text.isNotEmpty) AiText(text.toString()),
        for (final i in indexes) calls[i]!.build(i),
      ]),
      stopReason: stop,
      usage: usage,
      model: model,
    );
  }
}

class _CallBuilder {
  String id = '';
  String name = '';
  final _arguments = StringBuffer();

  void apply(Map call) {
    if (call['id'] is String && (call['id'] as String).isNotEmpty) id = call['id'] as String;
    final function = call['function'];
    if (function is Map) {
      if (function['name'] is String && (function['name'] as String).isNotEmpty) name = function['name'] as String;
      if (function['arguments'] is String) _arguments.write(function['arguments']);
    }
  }

  AiToolUse build(int index) {
    final raw = _arguments.toString();
    final input = decodeToolInput(raw);
    // Ollama ne donne pas toujours d'identifiant : il en faut un pour relier le résultat à l'appel.
    return AiToolUse(id: id.isEmpty ? 'call_$index' : id, name: name, input: input, rawInput: input == null ? raw : null);
  }
}
