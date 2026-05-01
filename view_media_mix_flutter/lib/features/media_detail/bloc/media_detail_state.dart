import 'package:equatable/equatable.dart';

import '../../home/domain/home_models.dart';
import '../domain/media_detail_models.dart';

enum MediaDetailStatus {
  initial,
  loading,
  success,
  failure,
}

enum MediaDetailSimilarStatus {
  initial,
  loading,
  success,
  failure,
}

class MediaDetailState extends Equatable {
  const MediaDetailState({
    required this.status,
    required this.similarStatus,
    this.detail,
    this.errorMessage,
    this.similarItems = const [],
    this.similarErrorMessage,
  });

  const MediaDetailState.initial()
      : this(
    status: MediaDetailStatus.initial,
    similarStatus: MediaDetailSimilarStatus.initial,
  );

  final MediaDetailStatus status;
  final MediaDetailSimilarStatus similarStatus;

  final MediaDetailVm? detail;
  final String? errorMessage;

  final List<MediaCardVm> similarItems;
  final String? similarErrorMessage;

  MediaDetailState copyWith({
    MediaDetailStatus? status,
    MediaDetailSimilarStatus? similarStatus,
    MediaDetailVm? detail,
    String? errorMessage,
    List<MediaCardVm>? similarItems,
    String? similarErrorMessage,
  }) {
    return MediaDetailState(
      status: status ?? this.status,
      similarStatus: similarStatus ?? this.similarStatus,
      detail: detail ?? this.detail,
      errorMessage: errorMessage,
      similarItems: similarItems ?? this.similarItems,
      similarErrorMessage: similarErrorMessage,
    );
  }

  @override
  List<Object?> get props => [
    status,
    similarStatus,
    detail,
    errorMessage,
    similarItems,
    similarErrorMessage,
  ];
}