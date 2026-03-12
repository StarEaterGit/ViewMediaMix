import 'package:equatable/equatable.dart';

import '../domain/media_detail_models.dart';

enum MediaDetailStatus {
  initial,
  loading,
  success,
  failure,
}

class MediaDetailState extends Equatable {
  const MediaDetailState({
    required this.status,
    this.detail,
    this.errorMessage,
  });

  const MediaDetailState.initial()
      : this(
    status: MediaDetailStatus.initial,
  );

  final MediaDetailStatus status;
  final MediaDetailVm? detail;
  final String? errorMessage;

  MediaDetailState copyWith({
    MediaDetailStatus? status,
    MediaDetailVm? detail,
    String? errorMessage,
  }) {
    return MediaDetailState(
      status: status ?? this.status,
      detail: detail ?? this.detail,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, detail, errorMessage];
}