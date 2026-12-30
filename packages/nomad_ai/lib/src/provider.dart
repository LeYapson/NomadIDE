/// Familles de fournisseurs prises en charge. Deux formats d'échange suffisent : celui d'Anthropic, et celui
/// d'OpenAI, que parlent aussi Mistral, OpenRouter, LM Studio et Ollama (son API compatible, sous `/v1`).
enum AiProviderKind {
  /// API d'Anthropic (modèles Claude).
  anthropic(defaultBaseUrl: 'https://api.anthropic.com', needsKey: true, defaultModel: 'claude-opus-5-5'),

  /// Toute API compatible OpenAI (OpenAI, Mistral, OpenRouter, LM Studio…) : l'adresse se règle.
  openai(defaultBaseUrl: 'https://api.openai.com/v1', needsKey: true, defaultModel: ''),

  /// Modèle local servi par Ollama : rien ne quitte l'ordinateur, pas de clé.
  ollama(defaultBaseUrl: 'http://localhost:11434/v1', needsKey: false, defaultModel: '');

  const AiProviderKind({required this.defaultBaseUrl, required this.needsKey, required this.defaultModel});

  final String defaultBaseUrl;
  final bool needsKey;

  /// Modèle proposé d'office ; vide : l'utilisateur le choisit dans la liste que donne le fournisseur.
  final String defaultModel;

  /// Format d'échange : Anthropic, ou celui d'OpenAI.
  bool get speaksOpenAi => this != anthropic;
}

/// Effort de raisonnement des modèles Claude récents (`output_config.effort`).
enum AiEffort { low, medium, high, xhigh, max }

/// Ce qu'il faut pour parler à un fournisseur.
class AiConfig {
  const AiConfig({required this.kind, required this.baseUrl, required this.model, this.apiKey = '', this.effort});

  final AiProviderKind kind;

  /// Adresse de l'API, sans `/` final (`https://api.anthropic.com`, `https://api.mistral.ai/v1`…).
  final String baseUrl;
  final String model;
  final String apiKey;

  /// Anthropic seulement ; `null` : la valeur par défaut du modèle.
  final AiEffort? effort;

  Uri endpoint(String path) => Uri.parse('${baseUrl.replaceAll(RegExp(r'/+$'), '')}$path');
}
