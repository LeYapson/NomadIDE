/// Clients des fournisseurs d'IA de l'agent de code (épopée J du PRD) : une conversation neutre, deux formats
/// d'échange (Anthropic ; OpenAI et ses compatibles, dont Ollama), réponse en flux et appels d'outils.
library;

export 'src/anthropic_client.dart' show AnthropicClient;
export 'src/client.dart' show AiClient;
export 'src/errors.dart';
export 'src/messages.dart';
export 'src/openai_client.dart' show OpenAiClient;
export 'src/provider.dart';
