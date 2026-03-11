import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/media_actions_repository.dart';
import '../domain/media_action_models.dart';
import 'library_sync_cubit.dart';
import 'media_actions_state.dart';
import 'media_favorites_cubit.dart';

class MediaActionsCubit extends Cubit<MediaActionsState> {
  MediaActionsCubit({
    required MediaActionsRepository repository,
    required MediaFavoritesCubit favoritesCubit,
    required LibrarySyncCubit librarySyncCubit,
    required this.mediaId,
    required bool initialIsFavorite,
  })  : _repository = repository,
        _favoritesCubit = favoritesCubit,
        _librarySyncCubit = librarySyncCubit,
        _initialIsFavorite = initialIsFavorite,
        super(const MediaActionsState()) {
    _favoritesCubit.seedFavorite(mediaId, initialIsFavorite);
  }

  final MediaActionsRepository _repository;
  final MediaFavoritesCubit _favoritesCubit;
  final LibrarySyncCubit _librarySyncCubit;
  final String mediaId;
  final bool _initialIsFavorite;

  bool get _currentFavorite => _favoritesCubit.favoriteOf(
    mediaId,
    fallback: _initialIsFavorite,
  );

  Future<void> toggleFavorite() async {
    final previous = _currentFavorite;
    final nextValue = !previous;

    _favoritesCubit.setFavorite(mediaId, nextValue);
    emit(state.copyWith(isBusy: true));

    try {
      await _repository.toggleFavorite(
        mediaId: mediaId,
        isFavorite: nextValue,
      );

      _librarySyncCubit.bump();
      emit(state.copyWith(isBusy: false));
    } catch (_) {
      _favoritesCubit.setFavorite(mediaId, previous);
      emit(state.copyWith(isBusy: false));
      rethrow;
    }
  }

  Future<void> markViewed() async {
    emit(state.copyWith(isBusy: true));
    try {
      await _repository.markViewed(mediaId: mediaId);
      _librarySyncCubit.bump();
      emit(state.copyWith(isBusy: false));
    } catch (_) {
      emit(state.copyWith(isBusy: false));
      rethrow;
    }
  }

  Future<void> setRating(int? score) async {
    emit(state.copyWith(isBusy: true));
    try {
      await _repository.setRating(
        mediaId: mediaId,
        score: score,
      );
      _librarySyncCubit.bump();
      emit(state.copyWith(isBusy: false));
    } catch (_) {
      emit(state.copyWith(isBusy: false));
      rethrow;
    }
  }

  Future<void> hideMedia() async {
    emit(state.copyWith(isBusy: true));
    try {
      await _repository.setVisibility(
        mediaId: mediaId,
        isHidden: true,
      );
      _librarySyncCubit.bump();
      emit(state.copyWith(isBusy: false));
    } catch (_) {
      emit(state.copyWith(isBusy: false));
      rethrow;
    }
  }

  Future<void> excludeFromRecommendations() async {
    emit(state.copyWith(isBusy: true));
    try {
      await _repository.setVisibility(
        mediaId: mediaId,
        excludeFromRecommendations: true,
      );
      _librarySyncCubit.bump();
      emit(state.copyWith(isBusy: false));
    } catch (_) {
      emit(state.copyWith(isBusy: false));
      rethrow;
    }
  }

  Future<List<SelectableUserListVm>> loadMyLists() {
    return _repository.getMyLists();
  }

  Future<void> addToList({
    required String listId,
    String? note,
  }) async {
    await _repository.addToList(
      listId: listId,
      mediaId: mediaId,
      note: note,
    );
    _librarySyncCubit.bump();
  }

  Future<void> removeFromList({
    required String listId,
  }) async {
    emit(state.copyWith(isBusy: true));
    try {
      await _repository.removeFromList(
        listId: listId,
        mediaId: mediaId,
      );
      _librarySyncCubit.bump();
      emit(state.copyWith(isBusy: false));
    } catch (_) {
      emit(state.copyWith(isBusy: false));
      rethrow;
    }
  }
}