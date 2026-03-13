import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/media_comments_repository.dart';
import 'media_comments_state.dart';

class MediaCommentsCubit extends Cubit<MediaCommentsState> {
  MediaCommentsCubit(this._repository)
      : super(const MediaCommentsState.initial());

  static const _pageSize = 20;

  final MediaCommentsRepository _repository;

  String? _mediaId;

  Future<void> load({
    required String mediaId,
  }) async {
    _mediaId = mediaId;

    emit(
      state.copyWith(
        status: MediaCommentsStatus.loading,
        errorMessage: null,
      ),
    );

    try {
      final page = await _repository.fetchComments(
        mediaId: mediaId,
        offset: 0,
        limit: _pageSize,
      );

      emit(
        state.copyWith(
          status: MediaCommentsStatus.success,
          items: page.items,
          nextOffset: page.nextOffset,
          isLoadingMore: false,
          isSubmitting: false,
          errorMessage: null,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: MediaCommentsStatus.failure,
          errorMessage: e.toString(),
        ),
      );
      rethrow;
    }
  }

  Future<void> reload() async {
    final mediaId = _mediaId;
    if (mediaId == null) return;
    await load(mediaId: mediaId);
  }

  Future<void> loadMore() async {
    final mediaId = _mediaId;
    if (mediaId == null) return;
    if (state.isLoadingMore) return;
    if (state.nextOffset == null) return;
    if (state.status != MediaCommentsStatus.success) return;

    emit(
      state.copyWith(
        isLoadingMore: true,
        errorMessage: null,
      ),
    );

    try {
      final page = await _repository.fetchComments(
        mediaId: mediaId,
        offset: state.nextOffset!,
        limit: _pageSize,
      );

      emit(
        state.copyWith(
          status: MediaCommentsStatus.success,
          items: [...state.items, ...page.items],
          nextOffset: page.nextOffset,
          isLoadingMore: false,
          errorMessage: null,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          isLoadingMore: false,
          errorMessage: e.toString(),
        ),
      );
      rethrow;
    }
  }

  Future<void> createComment({
    required String body,
    required bool containsSpoiler,
    String? parentCommentId,
  }) async {
    final mediaId = _mediaId;
    if (mediaId == null) return;

    emit(
      state.copyWith(
        isSubmitting: true,
        errorMessage: null,
      ),
    );

    try {
      await _repository.createComment(
        mediaId: mediaId,
        body: body,
        containsSpoiler: containsSpoiler,
        parentCommentId: parentCommentId,
      );

      final page = await _repository.fetchComments(
        mediaId: mediaId,
        offset: 0,
        limit: _pageSize,
      );

      emit(
        state.copyWith(
          status: MediaCommentsStatus.success,
          items: page.items,
          nextOffset: page.nextOffset,
          isSubmitting: false,
          errorMessage: null,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          isSubmitting: false,
          errorMessage: e.toString(),
        ),
      );
      rethrow;
    }
  }

  Future<void> updateComment({
    required String commentId,
    required String body,
    required bool containsSpoiler,
  }) async {
    final mediaId = _mediaId;
    if (mediaId == null) return;

    emit(
      state.copyWith(
        isSubmitting: true,
        errorMessage: null,
      ),
    );

    try {
      await _repository.updateComment(
        commentId: commentId,
        body: body,
        containsSpoiler: containsSpoiler,
      );

      final page = await _repository.fetchComments(
        mediaId: mediaId,
        offset: 0,
        limit: _pageSize,
      );

      emit(
        state.copyWith(
          status: MediaCommentsStatus.success,
          items: page.items,
          nextOffset: page.nextOffset,
          isSubmitting: false,
          errorMessage: null,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          isSubmitting: false,
          errorMessage: e.toString(),
        ),
      );
      rethrow;
    }
  }

  Future<void> deleteComment({
    required String commentId,
  }) async {
    final mediaId = _mediaId;
    if (mediaId == null) return;

    emit(
      state.copyWith(
        isSubmitting: true,
        errorMessage: null,
      ),
    );

    try {
      await _repository.deleteComment(commentId: commentId);

      final page = await _repository.fetchComments(
        mediaId: mediaId,
        offset: 0,
        limit: _pageSize,
      );

      emit(
        state.copyWith(
          status: MediaCommentsStatus.success,
          items: page.items,
          nextOffset: page.nextOffset,
          isSubmitting: false,
          errorMessage: null,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          isSubmitting: false,
          errorMessage: e.toString(),
        ),
      );
      rethrow;
    }
  }
}