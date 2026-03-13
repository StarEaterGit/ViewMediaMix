import 'package:equatable/equatable.dart';

import '../domain/media_comment_models.dart';

enum MediaCommentsStatus {
  initial,
  loading,
  success,
  failure,
}

class MediaCommentsState extends Equatable {
  const MediaCommentsState({
    required this.status,
    required this.items,
    required this.isLoadingMore,
    required this.isSubmitting,
    this.nextOffset,
    this.errorMessage,
  });

  const MediaCommentsState.initial()
      : this(
    status: MediaCommentsStatus.initial,
    items: const [],
    isLoadingMore: false,
    isSubmitting: false,
  );

  final MediaCommentsStatus status;
  final List<MediaCommentVm> items;
  final int? nextOffset;
  final bool isLoadingMore;
  final bool isSubmitting;
  final String? errorMessage;

  MediaCommentsState copyWith({
    MediaCommentsStatus? status,
    List<MediaCommentVm>? items,
    int? nextOffset,
    bool? isLoadingMore,
    bool? isSubmitting,
    String? errorMessage,
  }) {
    return MediaCommentsState(
      status: status ?? this.status,
      items: items ?? this.items,
      nextOffset: nextOffset,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [
    status,
    items,
    nextOffset,
    isLoadingMore,
    isSubmitting,
    errorMessage,
  ];
}