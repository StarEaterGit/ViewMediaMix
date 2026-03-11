import 'package:equatable/equatable.dart';

import '../../home/domain/home_models.dart';
import '../domain/library_models.dart';

enum LibraryItemsStatus {
  initial,
  loading,
  success,
  loadingMore,
  failure,
}

class LibraryItemsState extends Equatable {
  const LibraryItemsState({
    required this.status,
    this.activeBucket,
    this.items = const [],
    this.nextOffset,
    this.errorMessage,
  });

  const LibraryItemsState.initial()
      : this(status: LibraryItemsStatus.initial);

  final LibraryItemsStatus status;
  final LibraryBucketVm? activeBucket;
  final List<MediaCardVm> items;
  final int? nextOffset;
  final String? errorMessage;

  bool get canLoadMore =>
      nextOffset != null && status != LibraryItemsStatus.loadingMore;

  LibraryItemsState copyWith({
    LibraryItemsStatus? status,
    LibraryBucketVm? activeBucket,
    List<MediaCardVm>? items,
    int? nextOffset,
    bool clearNextOffset = false,
    String? errorMessage,
  }) {
    return LibraryItemsState(
      status: status ?? this.status,
      activeBucket: activeBucket ?? this.activeBucket,
      items: items ?? this.items,
      nextOffset: clearNextOffset ? null : (nextOffset ?? this.nextOffset),
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [
    status,
    activeBucket,
    items,
    nextOffset,
    errorMessage,
  ];
}