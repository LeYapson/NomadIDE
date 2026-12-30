import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:nomad_ai/nomad_ai.dart';
import 'package:test/test.dart';

/// Faux serveur : retient la requête et répond par [body] (morcelé pour simuler le réseau).
class FakeHttp extends http.BaseClient {
  FakeHttp(this.body, {this.status = 200});

  final String body;
  final int status;
  http.BaseRequest? last;
  String? lastBody;

  Map<String, Object?> get sentJson => jsonDecode(lastBody!) as Map<String, Object?>;

  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) async {
    last = request;
    if (request is http.Request) lastBody = request.body;
    final bytes = utf8.encode(body);
    // Morceaux de 7 octets : un événement SSE (et même un caractère UTF-8) peut être coupé n'importe où.
    final chunks = [for (var i = 0; i < bytes.length; i += 7) bytes.sublist(i, i + 7 > bytes.length ? bytes.length : i + 7)];
    return http.StreamedResponse(Stream.fromIterable(chunks), status);
  }
}

String sse(List<Map<String, Object?>> events, {bool named = true}) =>
    events.map((e) => '${named ? 'event: ${e['type']}\n' : ''}data: ${jsonEncode(e)}\n\n').join();

const anthropic = AiConfig(kind: AiProviderKind.anthropic, baseUrl: 'https://api.anthropic.com', model: 'claude-opus-5-5', apiKey: 'sk-test', effort: AiEffort.high);
const mistral = AiConfig(kind: AiProviderKind.openai, baseUrl: 'https://api.mistral.ai/v1/', model: 'mistral-large-latest', apiKey: 'k');
const ollama = AiConfig(kind: AiProviderKind.ollama, baseUrl: 'http://localhost:11434/v1', model: 'qwen2.5-coder');

const blinkTool = AiTool(
  name: 'write_file',
  description: 'Écrit un fichier du projet',
  inputSchema: {'type': 'object', 'properties': {'path': {'type': 'string'}}, 'required': ['path']},
);

void main() {
  group('Anthropic', () {
    test('texte en flux, raisonnement gardé tel quel, appel d\'outil décodé', () async {
      final http = FakeHttp(sse([
        {'type': 'message_start', 'message': {'model': 'claude-opus-5-5', 'usage': {'input_tokens': 120, 'cache_read_input_tokens': 30, 'output_tokens': 1}}},
        {'type': 'content_block_start', 'index': 0, 'content_block': {'type': 'thinking', 'thinking': ''}},
        {'type': 'content_block_delta', 'index': 0, 'delta': {'type': 'thinking_delta', 'thinking': 'La LED '}},
        {'type': 'content_block_delta', 'index': 0, 'delta': {'type': 'signature_delta', 'signature': 'sig=='}},
        {'type': 'content_block_stop', 'index': 0},
        {'type': 'content_block_start', 'index': 1, 'content_block': {'type': 'text', 'text': ''}},
        {'type': 'content_block_delta', 'index': 1, 'delta': {'type': 'text_delta', 'text': 'J’écris '}},
        {'type': 'content_block_delta', 'index': 1, 'delta': {'type': 'text_delta', 'text': 'le fichier.'}},
        {'type': 'content_block_stop', 'index': 1},
        {'type': 'content_block_start', 'index': 2, 'content_block': {'type': 'tool_use', 'id': 'toolu_1', 'name': 'write_file', 'input': {}}},
        {'type': 'content_block_delta', 'index': 2, 'delta': {'type': 'input_json_delta', 'partial_json': '{"path": "bl'}},
        {'type': 'content_block_delta', 'index': 2, 'delta': {'type': 'input_json_delta', 'partial_json': 'ink.ino"}'}},
        {'type': 'content_block_stop', 'index': 2},
        {'type': 'message_delta', 'delta': {'stop_reason': 'tool_use'}, 'usage': {'output_tokens': 42}},
        {'type': 'message_stop'},
      ]));
      final client = AiClient(anthropic, httpClient: http);

      final events = await client.stream(system: 'Tu aides.', messages: [AiMessage.user('Blink')], tools: [blinkTool]).toList();

      expect(events.whereType<AiTextDelta>().map((e) => e.text).join(), 'J’écris le fichier.');
      expect(events.whereType<AiToolUseStarted>().single.name, 'write_file');
      final done = events.last as AiTurnDone;
      expect(done.stopReason, AiStopReason.toolUse);
      expect(done.usage.inputTokens, 150);
      expect(done.usage.outputTokens, 42);
      final blocks = done.message.blocks;
      expect((blocks[0] as AiRawBlock).json, {'type': 'thinking', 'thinking': 'La LED ', 'signature': 'sig=='});
      expect((blocks[1] as AiText).text, 'J’écris le fichier.');
      expect((blocks[2] as AiToolUse).input, {'path': 'blink.ino'});

      // La requête : en-têtes, version d'API, outils diffusés au fil de l'eau, effort, repli côté serveur.
      expect(http.last!.url.toString(), 'https://api.anthropic.com/v1/messages');
      expect(http.last!.headers['x-api-key'], 'sk-test');
      expect(http.last!.headers['anthropic-version'], '2026-10-21');
      expect(http.last!.headers['anthropic-beta'], 'server-side-fallback-2026-07-01');
      final sent = http.sentJson;
      expect(sent['model'], 'claude-opus-5-5');
      expect(sent['stream'], true);
      expect(sent['system'], 'Tu aides.');
      expect(sent['output_config'], {'effort': 'high'});
      expect(sent['fallbacks'], 'default');
      expect((sent['tools'] as List).single, containsPair('eager_input_streaming', true));
    });

    test('le tour suivant renvoie les blocs inchangés, puis le résultat de l\'outil', () {
      final client = AnthropicClient(anthropic);
      const thinking = AiRawBlock({'type': 'thinking', 'thinking': 'x', 'signature': 's'});
      final body = client.requestBody(
        system: '',
        messages: [
          AiMessage.user('Blink'),
          const AiMessage(AiRole.assistant, [thinking, AiToolUse(id: 't1', name: 'write_file', input: {'path': 'a'})]),
          const AiMessage(AiRole.user, [AiToolResult(toolUseId: 't1', content: 'introuvable', isError: true)]),
        ],
        tools: const [],
        maxTokens: 1000,
      );
      final messages = body['messages'] as List;
      expect((messages[1] as Map)['content'], [
        {'type': 'thinking', 'thinking': 'x', 'signature': 's'},
        {'type': 'tool_use', 'id': 't1', 'name': 'write_file', 'input': {'path': 'a'}},
      ]);
      expect((messages[2] as Map)['content'], [
        {'type': 'tool_result', 'tool_use_id': 't1', 'content': 'introuvable', 'is_error': true},
      ]);
      expect(body.containsKey('system'), isFalse);
    });

    test('arguments d\'outil invalides : pas d\'objet inventé, le texte brut est gardé', () async {
      final http = FakeHttp(sse([
        {'type': 'content_block_start', 'index': 0, 'content_block': {'type': 'tool_use', 'id': 't', 'name': 'write_file', 'input': {}}},
        {'type': 'content_block_delta', 'index': 0, 'delta': {'type': 'input_json_delta', 'partial_json': '{"path": "a'}},
        {'type': 'content_block_stop', 'index': 0},
        {'type': 'message_delta', 'delta': {'stop_reason': 'max_tokens'}},
        {'type': 'message_stop'},
      ]));
      final done = (await AiClient(anthropic, httpClient: http).stream(system: '', messages: [AiMessage.user('x')]).toList()).last as AiTurnDone;
      final call = done.message.toolUses.single;
      expect(call.input, isNull);
      expect(call.rawInput, '{"path": "a');
      expect(done.stopReason, AiStopReason.maxTokens);
    });

    test('pas de repli ni d\'en-tête bêta pour un modèle qui ne le prend pas en charge', () {
      const old = AiConfig(kind: AiProviderKind.anthropic, baseUrl: 'https://api.anthropic.com', model: 'claude-haiku-4-5', apiKey: 'k');
      final client = AnthropicClient(old);
      expect(client.headers().containsKey('anthropic-beta'), isFalse);
      final body = client.requestBody(system: '', messages: [AiMessage.user('x')], tools: const [], maxTokens: 10);
      expect(body.containsKey('fallbacks'), isFalse);
      expect(body.containsKey('output_config'), isFalse);
    });

    test('erreur dans le flux (surcharge) : exception typée', () async {
      final http = FakeHttp(sse([
        {'type': 'error', 'error': {'type': 'overloaded_error', 'message': 'Overloaded'}},
      ]));
      expect(
        AiClient(anthropic, httpClient: http).stream(system: '', messages: [AiMessage.user('x')]).toList(),
        throwsA(isA<AiException>().having((e) => e.kind, 'kind', AiErrorKind.unavailable)),
      );
    });

    test('clé refusée : 401 avec le message du fournisseur', () async {
      final http = FakeHttp('{"type":"error","error":{"type":"authentication_error","message":"invalid x-api-key"}}', status: 401);
      expect(
        AiClient(anthropic, httpClient: http).listModels(),
        throwsA(isA<AiException>()
            .having((e) => e.kind, 'kind', AiErrorKind.unauthorized)
            .having((e) => e.message, 'message', 'invalid x-api-key')),
      );
    });

    test('liste des modèles', () async {
      final http = FakeHttp('{"data":[{"id":"claude-opus-5-5"},{"id":"claude-sonnet-5-5"}],"has_more":false}');
      expect(await AiClient(anthropic, httpClient: http).listModels(), ['claude-opus-5-5', 'claude-sonnet-5-5']);
      expect(http.last!.url.path, '/v1/models');
    });
  });

  group('compatibles OpenAI', () {
    test('texte en flux et appel d\'outil réparti sur plusieurs morceaux', () async {
      final http = FakeHttp([
        ...[
          {'model': 'mistral-large-2411', 'choices': [{'index': 0, 'delta': {'role': 'assistant', 'content': 'Je '}}]},
          {'choices': [{'index': 0, 'delta': {'content': 'compile.'}}]},
          {'choices': [{'index': 0, 'delta': {'tool_calls': [{'index': 0, 'id': 'call_9', 'type': 'function', 'function': {'name': 'write_file', 'arguments': '{"pa'}}]}}]},
          {'choices': [{'index': 0, 'delta': {'tool_calls': [{'index': 0, 'function': {'arguments': 'th":"b.ino"}'}}]}}]},
          {'choices': [{'index': 0, 'delta': {}, 'finish_reason': 'tool_calls'}], 'usage': {'prompt_tokens': 80, 'completion_tokens': 12}},
        ].map((e) => 'data: ${jsonEncode(e)}\n\n'),
        'data: [DONE]\n\n',
      ].join());

      final events = await AiClient(mistral, httpClient: http)
          .stream(system: 'Tu aides.', messages: [AiMessage.user('Blink')], tools: [blinkTool]).toList();

      expect(events.whereType<AiTextDelta>().map((e) => e.text).join(), 'Je compile.');
      final done = events.last as AiTurnDone;
      expect(done.stopReason, AiStopReason.toolUse);
      expect(done.model, 'mistral-large-2411');
      expect(done.usage.inputTokens, 80);
      expect(done.message.toolUses.single.id, 'call_9');
      expect(done.message.toolUses.single.input, {'path': 'b.ino'});

      expect(http.last!.url.toString(), 'https://api.mistral.ai/v1/chat/completions');
      expect(http.last!.headers['authorization'], 'Bearer k');
      final sent = http.sentJson;
      expect((sent['messages'] as List).first, {'role': 'system', 'content': 'Tu aides.'});
      expect(sent.containsKey('max_tokens'), isFalse, reason: 'la limite varie selon le modèle : trop haute, la requête serait refusée');
      expect(((sent['tools'] as List).single as Map)['function'], containsPair('name', 'write_file'));
    });

    test('conversation : appels d\'outils et résultats au format OpenAI', () {
      final body = OpenAiClient(mistral).requestBody(
        system: '',
        messages: [
          AiMessage.user('Blink'),
          const AiMessage(AiRole.assistant, [
            AiRawBlock({'type': 'thinking'}),
            AiText('Je regarde.'),
            AiToolUse(id: 'c1', name: 'read_file', input: {'path': 'a.ino'}),
          ]),
          const AiMessage(AiRole.user, [AiToolResult(toolUseId: 'c1', content: 'void setup(){}')]),
        ],
        tools: const [],
        maxTokens: 100,
      );
      expect(body['messages'], [
        {'role': 'user', 'content': 'Blink'},
        {
          'role': 'assistant',
          'content': 'Je regarde.',
          'tool_calls': [
            {'id': 'c1', 'type': 'function', 'function': {'name': 'read_file', 'arguments': '{"path":"a.ino"}'}},
          ],
        },
        {'role': 'tool', 'tool_call_id': 'c1', 'content': 'void setup(){}'},
      ]);
      expect(body.containsKey('tools'), isFalse);
    });

    test('Ollama : pas de clé, identifiant d\'appel fabriqué s\'il manque', () async {
      final http = FakeHttp([
        'data: ${jsonEncode({'choices': [{'index': 0, 'delta': {'tool_calls': [{'function': {'name': 'compile', 'arguments': '{}'}}]}, 'finish_reason': 'stop'}]})}\n\n',
        'data: [DONE]\n\n',
      ].join());
      final done = (await AiClient(ollama, httpClient: http).stream(system: '', messages: [AiMessage.user('x')]).toList()).last as AiTurnDone;
      expect(http.last!.headers.containsKey('authorization'), isFalse);
      expect(http.last!.url.toString(), 'http://localhost:11434/v1/chat/completions');
      expect(done.message.toolUses.single.id, 'call_0');
      expect(done.stopReason, AiStopReason.toolUse, reason: '« stop » avec des appels : on attend les résultats');
    });

    test('erreur au format Mistral', () {
      final http = FakeHttp('{"object":"error","message":"Invalid model: foo","type":"invalid_model"}', status: 400);
      expect(
        AiClient(mistral, httpClient: http).stream(system: '', messages: [AiMessage.user('x')]).toList(),
        throwsA(isA<AiException>()
            .having((e) => e.kind, 'kind', AiErrorKind.badRequest)
            .having((e) => e.message, 'message', 'Invalid model: foo')),
      );
    });

    test('texte en blocs typés (modèles Mistral qui raisonnent) : seul le texte est gardé', () async {
      final http = FakeHttp([
        'data: ${jsonEncode({'choices': [{'index': 0, 'delta': {'content': [{'type': 'thinking', 'thinking': [{'type': 'text', 'text': 'hmm'}]}]}}]})}\n\n',
        'data: ${jsonEncode({'choices': [{'index': 0, 'delta': {'content': [{'type': 'text', 'text': 'Bonjour'}]}, 'finish_reason': 'stop'}], 'usage': {'prompt_tokens': 5.0, 'completion_tokens': 2}})}\n\n',
        'data: [DONE]\n\n',
      ].join());
      final events = await AiClient(mistral, httpClient: http).stream(system: '', messages: [AiMessage.user('x')]).toList();
      expect(events.whereType<AiTextDelta>().map((e) => e.text).join(), 'Bonjour');
      expect((events.last as AiTurnDone).usage.inputTokens, 5);
    });

    test('erreur au milieu du flux (format Mistral) : exception avec le message', () {
      final http = FakeHttp('data: ${jsonEncode({'object': 'error', 'message': 'Service tier capacity exceeded'})}\n\n');
      expect(
        AiClient(mistral, httpClient: http).stream(system: '', messages: [AiMessage.user('x')]).toList(),
        throwsA(isA<AiException>().having((e) => e.message, 'message', 'Service tier capacity exceeded')),
      );
    });

    test('événement illisible : l\'erreur montre ce qui a été reçu', () {
      final http = FakeHttp('data: {pas du json\n\n');
      expect(
        AiClient(mistral, httpClient: http).stream(system: '', messages: [AiMessage.user('x')]).toList(),
        throwsA(isA<AiException>()
            .having((e) => e.kind, 'kind', AiErrorKind.protocol)
            .having((e) => e.message, 'message', contains('{pas du json'))),
      );
    });

    test('modèle réservé à un abonnement (402, Mistral) : erreur « facturation » avec le message', () {
      final http = FakeHttp('{"detail":"You need a subscription to access this API."}', status: 402);
      expect(
        AiClient(mistral, httpClient: http).stream(system: '', messages: [AiMessage.user('x')]).toList(),
        throwsA(isA<AiException>()
            .having((e) => e.kind, 'kind', AiErrorKind.billing)
            .having((e) => e.message, 'message', 'You need a subscription to access this API.')),
      );
    });

    test('liste des modèles triée', () async {
      final http = FakeHttp('{"object":"list","data":[{"id":"b"},{"id":"a"}]}');
      expect(await AiClient(ollama, httpClient: http).listModels(), ['a', 'b']);
      expect(http.last!.url.toString(), 'http://localhost:11434/v1/models');
    });
  });

  test('serveur injoignable : erreur réseau', () {
    final failing = _FailingHttp();
    expect(
      AiClient(ollama, httpClient: failing).listModels(),
      throwsA(isA<AiException>().having((e) => e.kind, 'kind', AiErrorKind.network)),
    );
  });
}

class _FailingHttp extends http.BaseClient {
  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) => Future.error(http.ClientException('Connection refused'));
}
