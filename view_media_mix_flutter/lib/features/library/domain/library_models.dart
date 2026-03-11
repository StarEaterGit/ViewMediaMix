import 'package:equatable/equatable.dart';

import '../../home/domain/home_models.dart';

enum LibraryBucketKind {
  userList,
  rating,
  mediaType,
}

class LibraryBucketVm extends Equatable {
  const LibraryBucketVm({
    required this.id,
    required this.code,
    required this.title,
    required this.count,
    required this.kind,
  });

  final String id;
  final String code;
  final String title;
  final int count;
  final LibraryBucketKind kind;

  @override
  List<Object?> get props => [id, code, title, count, kind];
}

class LibraryOverviewVm extends Equatable {
  const LibraryOverviewVm({
    required this.userLists,
    required this.ratings,
    required this.mediaTypes,
  });

  final List<LibraryBucketVm> userLists;
  final List<LibraryBucketVm> ratings;
  final List<LibraryBucketVm> mediaTypes;

  @override
  List<Object?> get props => [userLists, ratings, mediaTypes];
}

class LibraryItemsPageVm extends Equatable {
  const LibraryItemsPageVm({
    required this.items,
    required this.nextOffset,
  });

  final List<MediaCardVm> items;
  final int? nextOffset;

  @override
  List<Object?> get props => [items, nextOffset];
}