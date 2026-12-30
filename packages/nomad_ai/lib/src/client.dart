import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import 'anthropic_client.dart';
import 'errors.dart';
import 'messages.dart';
import 'openai_client.dart';
import 'provider.dart';

/// Client d'un fournisseur d'IA.
abstract class AiClient {
  /// Le client qui parle le format de [config.kind]. [httpClient] : un faux dans les tests.
  factory AiClient(AiConfig config, {http.Client? httpClient}) => config.kind.speaksOpenAi
      ? OpenAiClient(config, httpClient: httpClient)
      : AnthropicClient(config, httpClient: httpClient);

  AiConfig get config;

  /// Envoie la conversation et diffuse la réponse : des [AiTextDelta] au fil de l'eau, puis un [AiTurnDone].
  /// Annuler l'abonnement coupe la requête. Les erreurs arrivent comme des [AiException].
  Stream<AiEvent> stream({
    required String system,
    required List<AiMessage> messages,
    List<AiTool> tools = const [],
    int maxTokens = 64000,
  });

  /// Les modèles que la clé peut utiliser (ne consomme pas de jetons) : sert aussi de test de la clé.
  Future<List<String>> listModels();

  void close();
}

/// Plomberie commune : requêtes, délais, erreurs.
abstract class HttpAiClient implements AiClient {
  HttpAiClient(this.config, {http.Client? httpClient})
      : _http = httpClient ?? http.Client(),
        _ownsHttp = httpClient == null;

  @override
  final AiConfig config;
  final http.Client _http;
  final bool _ownsHttp;

  /// Délai pour recevoir les en-têtes de la réponse. Ensuite le flux peut durer : un long raisonnement
  /// laisse passer des minutes entre deux morceaux, sans être une panne.
  static const connectTimeout = Duration(seconds: 60);

  Map<String, String> headers();

  Future<Map<String, Object?>> getJson(Uri uri) async {
    final response = await _guard(() => _http.get(uri, headers: headers()).timeout(connectTimeout));
    if (response.statusCode >= 300) throw AiException.fromResponse(response.statusCode, response.body);
    try {
      final json = jsonDecode(utf8.decode(response.bodyBytes));
      if (json is Map<String, Object?>) return json;
    } on FormatException {
      // traité plus bas
    }
    throw const AiException(AiErrorKind.protocol, 'réponse illisible');
  }

  /// Ouvre une requête en flux ; renvoie le corps de la réponse (octets) si le statut est bon.
  Future<Stream<List<int>>> postStream(Uri uri, Map<String, Object?> body) async {
    final request = http.Request('POST', uri)
      ..headers.addAll({...headers(), 'content-type': 'application/json', 'accept': 'text/event-stream'})
      ..body = jsonEncode(body);
    final response = await _guard(() => _http.send(request).timeout(connectTimeout));
    if (response.statusCode >= 300) {
      final text = await _guard(() => response.stream.bytesToString().timeout(connectTimeout));
      throw AiException.fromResponse(response.statusCode, text);
    }
    return response.stream;
  }

  Future<T> _guard<T>(Future<T> Function() run) async {
    try {
      return await run();
    } on AiException {
      rethrow;
    } on TimeoutException {
      throw const AiException(AiErrorKind.network, 'pas de réponse du fournisseur');
    } on SocketException catch (e) {
      throw AiException(AiErrorKind.network, e.message);
    } on http.ClientException catch (e) {
      throw AiException(AiErrorKind.network, e.message);
    } on HandshakeException catch (e) {
      throw AiException(AiErrorKind.network, e.message);
    }
  }

  /// Traduit les erreurs réseau survenues pendant la lecture du flux.
  Stream<T> guardStream<T>(Stream<T> source) => source.handleError((Object e, StackTrace s) {
        if (e is AiException) throw e;
        if (e is SocketException) throw AiException(AiErrorKind.network, e.message);
        if (e is http.ClientException) throw AiException(AiErrorKind.network, e.message);
        if (e is FormatException) throw AiException(AiErrorKind.protocol, e.message);
        Error.throwWithStackTrace(e, s);
      });

  @override
  void close() {
    if (_ownsHttp) _http.close();
  }
}

/// Décode strictement les arguments d'un outil ; `null` si ce n'est pas un objet JSON valide.
Map<String, Object?>? decodeToolInput(String raw) {
  if (raw.trim().isEmpty) return const {};
  try {
    final json = jsonDecode(raw);
    return json is Map<String, Object?> ? json : null;
  } on FormatException {
    return null;
  }
}
