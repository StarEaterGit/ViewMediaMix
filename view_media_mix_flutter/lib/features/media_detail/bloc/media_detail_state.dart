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
    this.similarUsedMode = 'fallback',
    this.similarFallbackNoticeCode,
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

  /// Возможные значения:
  /// - ai
  /// - fallback
  final String similarUsedMode;

  /// Причина fallback, если backend её вернул.
  ///
  /// Например:
  /// - ai_provider_missing
  /// - ai_provider_failed
  /// - ai_no_titles
  /// - ai_no_matches
  final String? similarFallbackNoticeCode;

  final String? similarErrorMessage;

  bool get isSimilarAi => similarUsedMode == 'ai';
  bool get isSimilarFallback => similarUsedMode != 'ai';

  MediaDetailState copyWith({
    MediaDetailStatus? status,
    MediaDetailSimilarStatus? similarStatus,
    MediaDetailVm? detail,
    String? errorMessage,
    List<MediaCardVm>? similarItems,
    String? similarUsedMode,
    String? similarFallbackNoticeCode,
    bool clearSimilarFallbackNoticeCode = false,
    String? similarErrorMessage,
  }) {
    return MediaDetailState(
      status: status ?? this.status,
      similarStatus: similarStatus ?? this.similarStatus,
      detail: detail ?? this.detail,
      errorMessage: errorMessage,
      similarItems: similarItems ?? this.similarItems,
      similarUsedMode: similarUsedMode ?? this.similarUsedMode,
      similarFallbackNoticeCode: clearSimilarFallbackNoticeCode
          ? null
          : similarFallbackNoticeCode ?? this.similarFallbackNoticeCode,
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
    similarUsedMode,
    similarFallbackNoticeCode,
    similarErrorMessage,
  ];
}