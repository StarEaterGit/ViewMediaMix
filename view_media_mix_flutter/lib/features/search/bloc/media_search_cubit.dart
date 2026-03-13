import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/media_search_repository.dart';
import '../domain/media_search_models.dart';
import 'media_search_state.dart';

class MediaSearchCubit extends Cubit<MediaSearchState> {
  MediaSearchCubit(this._repository) : super(const MediaSearchState.initial());

  final MediaSearchRepository _repository;

  int _requestId = 0;

  Future<void> initialize({
    required String localeCode,
  }) async {
    emit(
      state.copyWith(
        status: MediaSearchStatus.loading,
        errorMessage: null,
      ),
    );

    try {
      final filters = await _repository.fetchFilters(localeCode: localeCode);
      emit(
        state.copyWith(
          filters: filters,
        ),
      );
      await _runSearch(
        localeCode: localeCode,
        reset: true,
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: MediaSearchStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> refresh({
    required String localeCode,
  }) {
    return _runSearch(
      localeCode: localeCode,
      reset: true,
    );
  }

  Future<void> setQuery(
      String value, {
        required String localeCode,
      }) async {
    emit(
      state.copyWith(
        query: value,
      ),
    );

    await _runSearch(
      localeCode: localeCode,
      reset: true,
    );
  }

  Future<void> setSortMode(
      SearchSortMode mode, {
        required String localeCode,
      }) async {
    emit(
      state.copyWith(
        sortMode: mode,
      ),
    );

    await _runSearch(
      localeCode: localeCode,
      reset: true,
    );
  }

  Future<void> applySelection(
      SearchSelectionVm selection, {
        required String localeCode,
      }) async {
    emit(
      state.copyWith(
        selection: selection,
      ),
    );

    await _runSearch(
      localeCode: localeCode,
      reset: true,
    );
  }

  Future<void> loadMore({
    required String localeCode,
  }) async {
    if (state.isLoadingMore) return;
    if (state.nextOffset == null) return;
    if (state.status != MediaSearchStatus.success) return;

    final requestId = ++_requestId;

    emit(
      state.copyWith(
        isLoadingMore: true,
        errorMessage: null,
      ),
    );

    try {
      final result = await _repository.search(
        localeCode: localeCode,
        query: state.query,
        sortMode: state.sortMode,
        selection: state.selection,
        offset: state.nextOffset!,
      );

      if (requestId != _requestId) return;

      emit(
        state.copyWith(
          status: MediaSearchStatus.success,
          items: [...state.items, ...result.$1],
          nextOffset: result.$2,
          isLoadingMore: false,
          errorMessage: null,
        ),
      );
    } catch (e) {
      if (requestId != _requestId) return;

      emit(
        state.copyWith(
          isLoadingMore: false,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> _runSearch({
    required String localeCode,
    required bool reset,
  }) async {
    final requestId = ++_requestId;

    emit(
      state.copyWith(
        status: MediaSearchStatus.loading,
        items: reset ? const [] : state.items,
        nextOffset: null,
        errorMessage: null,
        isLoadingMore: false,
      ),
    );

    try {
      final result = await _repository.search(
        localeCode: localeCode,
        query: state.query,
        sortMode: state.sortMode,
        selection: state.selection,
        offset: 0,
      );

      if (requestId != _requestId) return;

      emit(
        state.copyWith(
          status: MediaSearchStatus.success,
          items: result.$1,
          nextOffset: result.$2,
          isLoadingMore: false,
          errorMessage: null,
        ),
      );
    } catch (e) {
      if (requestId != _requestId) return;

      emit(
        state.copyWith(
          status: MediaSearchStatus.failure,
          errorMessage: e.toString(),
          isLoadingMore: false,
        ),
      );
    }
  }
}