import 'package:equatable/equatable.dart';

import '../domain/media_search_models.dart';

enum MediaSearchStatus {
  initial,
  loading,
  success,
  failure,
}

class MediaSearchState extends Equatable {
  const MediaSearchState({
    required this.status,
    required this.query,
    required this.sortMode,
    required this.selection,
    required this.items,
    required this.isLoadingMore,
    this.filters,
    this.nextOffset,
    this.errorMessage,
  });

  const MediaSearchState.initial()
      : this(
    status: MediaSearchStatus.initial,
    query: '',
    sortMode: SearchSortMode.popular,
    selection: const SearchSelectionVm.empty(),
    items: const [],
    isLoadingMore: false,
  );

  final MediaSearchStatus status;
  final SearchFiltersVm? filters;
  final String query;
  final SearchSortMode sortMode;
  final SearchSelectionVm selection;
  final List<SearchResultVm> items;
  final int? nextOffset;
  final bool isLoadingMore;
  final String? errorMessage;

  static const _unset = Object();

  MediaSearchState copyWith({
    MediaSearchStatus? status,
    Object? filters = _unset,
    String? query,
    SearchSortMode? sortMode,
    SearchSelectionVm? selection,
    List<SearchResultVm>? items,
    Object? nextOffset = _unset,
    bool? isLoadingMore,
    Object? errorMessage = _unset,
  }) {
    return MediaSearchState(
      status: status ?? this.status,
      filters: identical(filters, _unset) ? this.filters : filters as SearchFiltersVm?,
      query: query ?? this.query,
      sortMode: sortMode ?? this.sortMode,
      selection: selection ?? this.selection,
      items: items ?? this.items,
      nextOffset:
      identical(nextOffset, _unset) ? this.nextOffset : nextOffset as int?,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      errorMessage: identical(errorMessage, _unset)
          ? this.errorMessage
          : errorMessage as String?,
    );
  }

  @override
  List<Object?> get props => [
    status,
    filters,
    query,
    sortMode,
    selection,
    items,
    nextOffset,
    isLoadingMore,
    errorMessage,
  ];
}