import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/media_detail_repository.dart';
import 'media_detail_state.dart';

class MediaDetailCubit extends Cubit<MediaDetailState> {
  MediaDetailCubit(this._repository) : super(const MediaDetailState.initial());

  final MediaDetailRepository _repository;

  Future<void> load({
    required String mediaId,
    required String localeCode,
    bool markOpened = true,
  }) async {
    emit(
      state.copyWith(
        status: MediaDetailStatus.loading,
        errorMessage: null,
      ),
    );

    try {
      final detail = await _repository.fetchById(
        mediaId: mediaId,
        localeCode: localeCode,
      );

      emit(
        state.copyWith(
          status: MediaDetailStatus.success,
          detail: detail,
          errorMessage: null,
        ),
      );

      if (markOpened) {
        unawaited(_repository.markOpened(mediaId));
      }
    } catch (e) {
      emit(
        state.copyWith(
          status: MediaDetailStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> loadAiSimilarMedia({
    required String mediaId,
    required String localeCode,
  }) async {
    emit(
      state.copyWith(
        similarStatus: MediaDetailSimilarStatus.loading,
        similarItems: const [],
        similarUsedMode: 'fallback',
        clearSimilarFallbackNoticeCode: true,
        similarErrorMessage: null,
      ),
    );

    try {
      final result = await _repository.fetchAiSimilarMedia(
        mediaId: mediaId,
        localeCode: localeCode,
      );

      emit(
        state.copyWith(
          similarStatus: MediaDetailSimilarStatus.success,
          similarItems: result.items,
          similarUsedMode: result.usedMode,
          similarFallbackNoticeCode: result.fallbackNoticeCode,
          similarErrorMessage: null,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          similarStatus: MediaDetailSimilarStatus.failure,
          similarItems: const [],
          similarUsedMode: 'fallback',
          clearSimilarFallbackNoticeCode: true,
          similarErrorMessage: e.toString(),
        ),
      );
    }
  }
}