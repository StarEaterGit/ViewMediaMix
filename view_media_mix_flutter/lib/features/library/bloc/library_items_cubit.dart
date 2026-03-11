import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/library_repository.dart';
import '../domain/library_models.dart';
import 'library_items_state.dart';

class LibraryItemsCubit extends Cubit<LibraryItemsState> {
  LibraryItemsCubit(this._repository)
      : super(const LibraryItemsState.initial());

  static const int pageSize = 20;

  final LibraryRepository _repository;

  Future<void> selectBucket({
    required LibraryBucketVm bucket,
    required String localeCode,
  }) async {
    emit(
      state.copyWith(
        status: LibraryItemsStatus.loading,
        activeBucket: bucket,
        items: const [],
        clearNextOffset: true,
        errorMessage: null,
      ),
    );

    try {
      final page = await _repository.fetchPage(
        bucket: bucket,
        localeCode: localeCode,
        offset: 0,
        limit: pageSize,
      );

      emit(
        state.copyWith(
          status: LibraryItemsStatus.success,
          activeBucket: bucket,
          items: page.items,
          nextOffset: page.nextOffset,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: LibraryItemsStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> reload({
    required String localeCode,
  }) async {
    final bucket = state.activeBucket;
    if (bucket == null) return;

    await selectBucket(
      bucket: bucket,
      localeCode: localeCode,
    );
  }
  void clearSelection() {
    emit(const LibraryItemsState.initial());
  }
  Future<void> loadMore({
    required String localeCode,
  }) async {
    final bucket = state.activeBucket;
    final nextOffset = state.nextOffset;
    if (bucket == null || nextOffset == null || !state.canLoadMore) {
      return;
    }

    emit(
      state.copyWith(
        status: LibraryItemsStatus.loadingMore,
      ),
    );

    try {
      final page = await _repository.fetchPage(
        bucket: bucket,
        localeCode: localeCode,
        offset: nextOffset,
        limit: pageSize,
      );

      emit(
        state.copyWith(
          status: LibraryItemsStatus.success,
          items: [...state.items, ...page.items],
          nextOffset: page.nextOffset,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: LibraryItemsStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}