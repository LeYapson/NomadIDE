/// Conversation, indépendante du fournisseur. Chaque client la traduit dans son format.
library;

enum AiRole { user, assistant }

/// Un message : un rôle et des blocs.
class AiMessage {
  const AiMessage(this.role, this.blocks);

  AiMessage.user(String text) : this(AiRole.user, [AiText(text)]);

  final AiRole role;
  final List<AiBlock> blocks;

  /// Le texte des blocs [AiText], mis bout à bout.
  String get text => blocks.whereType<AiText>().map((b) => b.text).join();

  List<AiToolUse> get toolUses => blocks.whereType<AiToolUse>().toList();
}

sealed class AiBlock {
  const AiBlock();
}

class AiText extends AiBlock {
  const AiText(this.text);
  final String text;
}

/// L'agent demande d'exécuter un outil.
class AiToolUse extends AiBlock {
  const AiToolUse({required this.id, required this.name, required this.input, this.rawInput});

  final String id;
  final String name;

  /// Arguments décodés ; `null` si le modèle a produit un JSON invalide ([rawInput] dit ce qu'il a envoyé).
  final Map<String, Object?>? input;
  final String? rawInput;
}

/// Résultat d'un outil, renvoyé au modèle dans un message de l'utilisateur.
class AiToolResult extends AiBlock {
  const AiToolResult({required this.toolUseId, required this.content, this.isError = false});

  final String toolUseId;
  final String content;
  final bool isError;
}

/// Bloc propre à un fournisseur (raisonnement d'un modèle Claude, bascule vers un modèle de repli…), gardé
/// tel quel : l'API d'Anthropic exige qu'on le lui renvoie inchangé au tour suivant. Les autres formats l'ignorent.
class AiRawBlock extends AiBlock {
  const AiRawBlock(this.json);
  final Map<String, Object?> json;

  String get type => json['type'] as String? ?? '';
}

/// Outil proposé au modèle : nom, description et schéma JSON de ses arguments.
class AiTool {
  const AiTool({required this.name, required this.description, required this.inputSchema});

  final String name;
  final String description;
  final Map<String, Object?> inputSchema;
}

/// Pourquoi le modèle a rendu la main.
enum AiStopReason {
  /// Réponse terminée.
  endTurn,

  /// Il attend le résultat d'un ou plusieurs outils.
  toolUse,

  /// Coupé par la limite de longueur : un outil demandé peut avoir des arguments tronqués, ne pas l'exécuter.
  maxTokens,

  /// Le fournisseur a refusé de répondre ; ne pas exécuter les outils de ce tour.
  refusal,

  other,
}

/// Jetons consommés par un tour (ordre de grandeur du coût, affiché à l'utilisateur).
class AiUsage {
  const AiUsage({this.inputTokens = 0, this.outputTokens = 0});

  final int inputTokens;
  final int outputTokens;

  AiUsage operator +(AiUsage other) =>
      AiUsage(inputTokens: inputTokens + other.inputTokens, outputTokens: outputTokens + other.outputTokens);
}

/// Événements d'une réponse en flux.
sealed class AiEvent {
  const AiEvent();
}

/// Morceau de texte de la réponse, à afficher au fil de l'eau.
class AiTextDelta extends AiEvent {
  const AiTextDelta(this.text);
  final String text;
}

/// Le modèle commence à demander un outil (ses arguments arrivent ensuite).
class AiToolUseStarted extends AiEvent {
  const AiToolUseStarted({required this.id, required this.name});
  final String id;
  final String name;
}

/// Fin du tour : le message complet de l'assistant, à ajouter tel quel à la conversation.
class AiTurnDone extends AiEvent {
  const AiTurnDone({required this.message, required this.stopReason, required this.usage, this.model});

  final AiMessage message;
  final AiStopReason stopReason;
  final AiUsage usage;

  /// Modèle qui a réellement répondu (différent du modèle demandé après une bascule de repli).
  final String? model;
}
