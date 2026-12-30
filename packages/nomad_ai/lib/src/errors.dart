import 'dart:convert';

enum AiErrorKind {
  /// Clé absente, invalide ou sans droit (401, 403).
  unauthorized,

  /// Modèle ou adresse inconnus (404).
  notFound,

  /// Trop de requêtes, ou crédit épuisé (429).
  rateLimited,

  /// Le compte n'a pas accès à ce modèle ou à cette API : abonnement ou crédit requis (402).
  billing,

  /// Fournisseur surchargé ou en panne (5xx, 529).
  unavailable,

  /// Requête refusée (400, 422) : modèle incompatible, conversation trop longue…
  badRequest,

  /// Pas de réponse : réseau coupé, adresse injoignable, serveur local éteint.
  network,

  /// Réponse illisible.
  protocol,
}

class AiException implements Exception {
  const AiException(this.kind, this.message, {this.statusCode});

  final AiErrorKind kind;

  /// Message du fournisseur quand il en donne un (en anglais le plus souvent).
  final String message;
  final int? statusCode;

  /// Erreur tirée d'une réponse HTTP en échec.
  factory AiException.fromResponse(int status, String body) {
    final kind = switch (status) {
      401 || 403 => AiErrorKind.unauthorized,
      402 => AiErrorKind.billing,
      404 => AiErrorKind.notFound,
      429 => AiErrorKind.rateLimited,
      400 || 413 || 422 => AiErrorKind.badRequest,
      >= 500 => AiErrorKind.unavailable,
      _ => AiErrorKind.protocol,
    };
    return AiException(kind, _messageOf(body), statusCode: status);
  }

  /// `{"error": {"message": "..."}}` (Anthropic, OpenAI), `{"error": "..."}` (Ollama), `{"message": "..."}` (Mistral).
  static String _messageOf(String body) {
    try {
      final json = jsonDecode(body);
      if (json is Map) {
        final error = json['error'];
        if (error is Map && error['message'] is String) return error['message'] as String;
        if (error is String) return error;
        if (json['message'] is String) return json['message'] as String;
        if (json['detail'] is String) return json['detail'] as String;
      }
    } on FormatException {
      // corps non JSON
    }
    final trimmed = body.trim();
    return trimmed.length > 300 ? '${trimmed.substring(0, 300)}…' : trimmed;
  }

  @override
  String toString() => 'AiException(${kind.name}${statusCode == null ? '' : ', $statusCode'}): $message';
}
