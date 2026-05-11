import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/recommendations_repository.dart';
import 'recommendations_state.dart';

class RecommendationsCubit extends Cubit<RecommendationsState> {
  RecommendationsCubit(this._repository)
      : super(const RecommendationsState.initial());

  static const int pageSize = 5;

  final RecommendationsRepository _repository;

  Future<void> initialize({
    required String localeCode,
  }) async {
    emit(
      state.copyWith(
        status: RecommendationsStatus.loading,
        errorMessage: null,
        fallbackNoticeCode: null,
      ),
    );

    try {
      final config = await _repository.fetchConfig(
        localeCode: localeCode,
      );

      final algorithmCode = config.defaultAlgorithm;

      emit(
        state.copyWith(
          config: config,
          selectedAlgorithmCode: algorithmCode,
          usedAlgorithmCode: algorithmCode,
          errorMessage: null,
          fallbackNoticeCode: null,
        ),
      );

      await refresh(
        localeCode: localeCode,
        forceRefreshBatch: true,
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: RecommendationsStatus.failure,
          errorMessage: e.toString(),
          fallbackNoticeCode: null,
        ),
      );
    }
  }

  Future<void> refresh({
    required String localeCode,
    bool forceRefreshBatch = true,
  }) async {
    final keepVisible = state.status == RecommendationsStatus.success;

    emit(
      state.copyWith(
        status: keepVisible
            ? RecommendationsStatus.success
            : RecommendationsStatus.loading,
        isRefreshingFeed: keepVisible,
        errorMessage: null,
        fallbackNoticeCode: null,
      ),
    );

    try {
      final result = await _repository.fetchFeed(
        localeCode: localeCode,
        algorithmCode: state.selectedAlgorithmCode,
        mediaTypeCodes: state.selectedTypeCodes,
        offset: 0,
        limit: pageSize,
        refresh: forceRefreshBatch,
      );

      emit(
        state.copyWith(
          status: RecommendationsStatus.success,
          items: result.items,
          nextOffset: result.nextOffset,
          clearNextOffset: result.nextOffset == null,
          usedAlgorithmCode: result.usedAlgorithmCode,
          fallbackNoticeCode: result.fallbackNoticeCode,
          isLoadingMore: false,
          isConsuming: false,
          isRefreshingFeed: false,
          errorMessage: null,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: RecommendationsStatus.failure,
          isLoadingMore: false,
          isConsuming: false,
          isRefreshingFeed: false,
          errorMessage: e.toString(),
          fallbackNoticeCode: null,
        ),
      );
      rethrow;
    }
  }

  Future<void> toggleType({
    required String localeCode,
    required String typeCode,
  }) async {
    final next = Set<String>.from(state.selectedTypeCodes);

    if (next.contains(typeCode)) {
      next.remove(typeCode);
    } else {
      next.add(typeCode);
    }

    emit(
      state.copyWith(
        selectedTypeCodes: next.toList()..sort(),
        errorMessage: null,
        fallbackNoticeCode: null,
      ),
    );

    await refresh(
      localeCode: localeCode,
      forceRefreshBatch: false,
    );
  }

  Future<void> showAllTypes({
    required String localeCode,
  }) async {
    emit(
      state.copyWith(
        selectedTypeCodes: const [],
        errorMessage: null,
        fallbackNoticeCode: null,
      ),
    );

    await refresh(
      localeCode: localeCode,
      forceRefreshBatch: false,
    );
  }

  Future<void> loadMore({
    required String localeCode,
  }) async {
    if (state.isLoadingMore) return;
    if (state.nextOffset == null) return;
    if (state.status != RecommendationsStatus.success) return;

    emit(
      state.copyWith(
        isLoadingMore: true,
        errorMessage: null,
        fallbackNoticeCode: null,
      ),
    );

    try {
      final result = await _repository.fetchFeed(
        localeCode: localeCode,
        algorithmCode: state.selectedAlgorithmCode,
        mediaTypeCodes: state.selectedTypeCodes,
        offset: state.nextOffset!,
        limit: pageSize,
        refresh: false,
      );

      emit(
        state.copyWith(
          items: [...state.items, ...result.items],
          nextOffset: result.nextOffset,
          clearNextOffset: result.nextOffset == null,
          isLoadingMore: false,
          errorMessage: null,
          fallbackNoticeCode: null,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          isLoadingMore: false,
          errorMessage: e.toString(),
          fallbackNoticeCode: null,
        ),
      );
      rethrow;
    }
  }

  Future<void> dismissCurrent({
    required String localeCode,
  }) async {
    final current = state.currentItem;
    if (current == null || state.isConsuming) return;

    emit(
      state.copyWith(
        isConsuming: true,
        errorMessage: null,
        fallbackNoticeCode: null,
      ),
    );

    try {
      await _repository.dismiss(
        recommendationId: current.recommendationId,
        mediaId: current.mediaId,
      );

      final remaining = state.items.skip(1).toList();

      emit(
        state.copyWith(
          items: remaining,
          isConsuming: false,
          errorMessage: null,
          fallbackNoticeCode: null,
        ),
      );

      if (remaining.length <= 2 && state.nextOffset != null) {
        unawaited(loadMore(localeCode: localeCode));
      }
    } catch (e) {
      emit(
        state.copyWith(
          isConsuming: false,
          errorMessage: e.toString(),
          fallbackNoticeCode: null,
        ),
      );
      rethrow;
    }
  }

  Future<void> rateCurrent({
    required String localeCode,
    required int score,
  }) async {
    final current = state.currentItem;
    if (current == null || state.isConsuming) return;

    emit(
      state.copyWith(
        isConsuming: true,
        errorMessage: null,
        fallbackNoticeCode: null,
      ),
    );

    try {
      await _repository.rate(
        recommendationId: current.recommendationId,
        mediaId: current.mediaId,
        score: score,
      );

      final remaining = state.items.skip(1).toList();

      emit(
        state.copyWith(
          items: remaining,
          isConsuming: false,
          errorMessage: null,
          fallbackNoticeCode: null,
        ),
      );

      if (remaining.length <= 2 && state.nextOffset != null) {
        unawaited(loadMore(localeCode: localeCode));
      }
    } catch (e) {
      emit(
        state.copyWith(
          isConsuming: false,
          errorMessage: e.toString(),
          fallbackNoticeCode: null,
        ),
      );
      rethrow;
    }
  }

  Future<void> setTypes({
    required String localeCode,
    required List<String> typeCodes,
  }) async {
    final normalized = typeCodes
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toSet()
        .toList()
      ..sort();

    final current = [...state.selectedTypeCodes]..sort();

    if (_sameSelection(normalized, current)) return;

    emit(
      state.copyWith(
        selectedTypeCodes: normalized,
        errorMessage: null,
        fallbackNoticeCode: null,
      ),
    );

    await refresh(
      localeCode: localeCode,
      forceRefreshBatch: false,
    );
  }

  bool _sameSelection(List<String> a, List<String> b) {
    if (a.length != b.length) return false;

    final aSet = a.toSet();
    final bSet = b.toSet();

    if (aSet.length != bSet.length) return false;

    for (final value in aSet) {
      if (!bSet.contains(value)) return false;
    }

    return true;
  }

  Future<void> clearAll({
    required String localeCode,
  }) async {
    if (state.isClearing) return;

    emit(
      state.copyWith(
        isClearing: true,
        errorMessage: null,
        fallbackNoticeCode: null,
      ),
    );

    try {
      await _repository.clearAll();

      emit(
        state.copyWith(
          isClearing: false,
          errorMessage: null,
          fallbackNoticeCode: null,
        ),
      );

      await refresh(
        localeCode: localeCode,
        forceRefreshBatch: true,
      );
    } catch (e) {
      emit(
        state.copyWith(
          isClearing: false,
          errorMessage: e.toString(),
          fallbackNoticeCode: null,
        ),
      );
      rethrow;
    }
  }
}