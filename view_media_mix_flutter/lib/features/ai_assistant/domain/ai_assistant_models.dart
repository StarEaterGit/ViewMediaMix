import 'package:equatable/equatable.dart';

import '../../home/domain/home_models.dart';

enum AiAssistantSourceKind {
  userList,
  ratings,
  favorites,
}

enum AiAssistantMessageAuthor {
  user,
  assistant,
}

class AiAssistantSourceVm extends Equatable {
  const AiAssistantSourceVm({
    required this.id,
    required this.title,
    required this.count,
    required this.kind,
  });

  final String id;
  final String title;
  final int count;
  final AiAssistantSourceKind kind;

  @override
  List<Object?> get props => [id, title, count, kind];
}

class AiAssistantRecommendationResult extends Equatable {
  const AiAssistantRecommendationResult({
    required this.items,
    required this.summary,
  });

  final List<MediaCardVm> items;
  final String summary;

  @override
  List<Object?> get props => [items, summary];
}

class AiAssistantChatMessageVm extends Equatable {
  const AiAssistantChatMessageVm({
    required this.id,
    required this.author,
    required this.text,
    required this.createdAt,
    this.items = const [],
    this.canSave = false,
  });

  final String id;
  final AiAssistantMessageAuthor author;
  final String text;
  final DateTime createdAt;
  final List<MediaCardVm> items;
  final bool canSave;

  bool get hasItems => items.isNotEmpty;

  @override
  List<Object?> get props => [
    id,
    author,
    text,
    createdAt,
    items,
    canSave,
  ];
}