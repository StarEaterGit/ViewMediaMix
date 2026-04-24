import 'package:equatable/equatable.dart';

import '../../home/domain/home_models.dart';
import '../domain/ai_assistant_models.dart';

enum AiAssistantStatus {
  initial,
  loading,
  ready,
  failure,
}

class AiAssistantState extends Equatable {
  const AiAssistantState({
    this.status = AiAssistantStatus.initial,
    this.sources = const [],
    this.selectedSourceIds = const [],
    this.messages = const [],
    this.isSending = false,
    this.isSaving = false,
    this.errorMessage,
    this.lastRecommendedItems = const [],
  });

  final AiAssistantStatus status;
  final List<AiAssistantSourceVm> sources;
  final List<String> selectedSourceIds;
  final List<AiAssistantChatMessageVm> messages;
  final bool isSending;
  final bool isSaving;
  final String? errorMessage;
  final List<MediaCardVm> lastRecommendedItems;

  bool get hasSelectedSources => selectedSourceIds.isNotEmpty;

  AiAssistantState copyWith({
    AiAssistantStatus? status,
    List<AiAssistantSourceVm>? sources,
    List<String>? selectedSourceIds,
    List<AiAssistantChatMessageVm>? messages,
    bool? isSending,
    bool? isSaving,
    String? errorMessage,
    bool clearError = false,
    List<MediaCardVm>? lastRecommendedItems,
  }) {
    return AiAssistantState(
      status: status ?? this.status,
      sources: sources ?? this.sources,
      selectedSourceIds: selectedSourceIds ?? this.selectedSourceIds,
      messages: messages ?? this.messages,
      isSending: isSending ?? this.isSending,
      isSaving: isSaving ?? this.isSaving,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
      lastRecommendedItems:
      lastRecommendedItems ?? this.lastRecommendedItems,
    );
  }

  @override
  List<Object?> get props => [
    status,
    sources,
    selectedSourceIds,
    messages,
    isSending,
    isSaving,
    errorMessage,
    lastRecommendedItems,
  ];
}