import 'package:flutter_bloc/flutter_bloc.dart';

import '../../home/domain/home_models.dart';

import '../domain/ai_assistant_models.dart';
import '../repositories/ai_assistant_repository.dart';
import 'ai_assistant_state.dart';

class AiAssistantCubit extends Cubit<AiAssistantState> {
  AiAssistantCubit(this._repository) : super(const AiAssistantState());

  final AiAssistantRepository _repository;

  Future<void> load() async {
    emit(
      state.copyWith(
        status: AiAssistantStatus.loading,
        clearError: true,
      ),
    );

    try {
      final sources = await _repository.loadSources();

      final defaultSelected = sources
          .where(
            (source) =>
        source.kind == AiAssistantSourceKind.ratings ||
            source.kind == AiAssistantSourceKind.favorites,
      )
          .map((source) => source.id)
          .toList();

      emit(
        state.copyWith(
          status: AiAssistantStatus.ready,
          sources: sources,
          selectedSourceIds: defaultSelected,
          messages: [
            AiAssistantChatMessageVm(
              id: DateTime.now().microsecondsSinceEpoch.toString(),
              author: AiAssistantMessageAuthor.assistant,
              text:
              'Выберите списки, напишите запрос, и я соберу подборку. Например: “посоветуй мне какое аниме пересмотреть”.',
              createdAt: DateTime.now(),
            ),
          ],
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: AiAssistantStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  void toggleSource(String sourceId) {
    final selected = state.selectedSourceIds.toSet();

    if (selected.contains(sourceId)) {
      selected.remove(sourceId);
    } else {
      selected.add(sourceId);
    }

    emit(
      state.copyWith(
        selectedSourceIds: selected.toList(),
        clearError: true,
      ),
    );
  }

  Future<void> sendMessage(String rawMessage) async {
    final message = rawMessage.trim();

    if (message.isEmpty || state.isSending) return;

    if (state.selectedSourceIds.isEmpty) {
      emit(
        state.copyWith(
          errorMessage: 'Выберите хотя бы один источник для анализа.',
        ),
      );
      return;
    }

    final userMessage = AiAssistantChatMessageVm(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      author: AiAssistantMessageAuthor.user,
      text: message,
      createdAt: DateTime.now(),
    );

    emit(
      state.copyWith(
        isSending: true,
        clearError: true,
        messages: [
          ...state.messages,
          userMessage,
        ],
      ),
    );

    try {
      final result = await _repository.recommend(
        message: message,
        selectedSourceIds: state.selectedSourceIds,
        limit: 5,
      );

      final assistantMessage = AiAssistantChatMessageVm(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        author: AiAssistantMessageAuthor.assistant,
        text: result.summary,
        createdAt: DateTime.now(),
        items: result.items,
        canSave: result.items.isNotEmpty,
      );

      emit(
        state.copyWith(
          isSending: false,
          messages: [
            ...state.messages,
            assistantMessage,
          ],
          lastRecommendedItems: result.items,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          isSending: false,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> saveLastAsList(String rawTitle) async {
    final title = rawTitle.trim();
    final items = state.lastRecommendedItems;

    if (title.isEmpty || items.isEmpty || state.isSaving) return;

    emit(
      state.copyWith(
        isSaving: true,
        clearError: true,
      ),
    );

    try {
      await _repository.saveAsAiList(
        title: title,
        mediaIds: items.map((item) => item.id).toList(),
      );

      final savedMessage = AiAssistantChatMessageVm(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        author: AiAssistantMessageAuthor.assistant,
        text: 'Готово. Я сохранил подборку как AI-список “$title”.',
        createdAt: DateTime.now(),
      );

      emit(
        state.copyWith(
          isSaving: false,
          messages: [
            ...state.messages,
            savedMessage,
          ],
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          isSaving: false,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}