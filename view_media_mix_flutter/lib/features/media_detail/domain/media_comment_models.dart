import 'package:equatable/equatable.dart';

class MediaCommentVm extends Equatable {
  const MediaCommentVm({
    required this.id,
    required this.mediaId,
    required this.authorProfileId,
    required this.authorNickname,
    required this.body,
    required this.containsSpoiler,
    required this.createdAt,
    required this.isMine,
    this.updatedAt,
    this.deletedAt,
    this.parentCommentId,
    this.authorRating,
  });

  final String id;
  final String mediaId;
  final String authorProfileId;
  final String authorNickname;
  final String body;
  final bool containsSpoiler;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final DateTime? deletedAt;
  final String? parentCommentId;
  final bool isMine;
  final int? authorRating;

  bool get isDeleted => deletedAt != null;

  @override
  List<Object?> get props => [
    id,
    mediaId,
    authorProfileId,
    authorNickname,
    body,
    containsSpoiler,
    createdAt,
    updatedAt,
    deletedAt,
    parentCommentId,
    isMine,
    authorRating,
  ];
}

class MediaCommentsPageVm extends Equatable {
  const MediaCommentsPageVm({
    required this.items,
    required this.nextOffset,
  });

  final List<MediaCommentVm> items;
  final int? nextOffset;

  @override
  List<Object?> get props => [items, nextOffset];
}