import 'package:equatable/equatable.dart';

import '../domain/recommendation_models.dart';

enum RecommendationsStatus {
  initial,
  loading,
  success,
  failure,
}

class RecommendationsState extends Equatable {
  const RecommendationsState({
    required this.status,
    required this.items,
    required this.selectedTypeCodes,
    required this.selectedAlgorithmCode,
    required this.usedAlgorithmCode,
    this.config,
    this.nextOffset,
    this.isLoadingMore = false,
    this.isConsuming = false,
    this.isClearing = false,
    this.isRefreshingFeed = false,
    this.errorMessage,
    this.fallbackNoticeCode,
  });

  const RecommendationsState.initial()
      : this(
    status: RecommendationsStatus.initial,
    items: const [],
    selectedTypeCodes: const [],
    selectedAlgorithmCode: '',
    usedAlgorithmCode: '',
  );

  final RecommendationsStatus status;
  final RecommendationConfigVm? config;
  final List<RecommendationItemVm> items;
  final List<String> selectedTypeCodes;

  /// Алгоритм, который пользователь выбрал или который стоит в настройках.
  /// Например: ai_picks_v1.
  final String selectedAlgorithmCode;

  /// Алгоритм, который реально использовался backend-ом.
  /// Например: selectedAlgorithmCode = ai_picks_v1,
  /// но usedAlgorithmCode = popular_v1, если AI провайдер удалён/не сработал.
  final String usedAlgorithmCode;

  final int? nextOffset;
  final bool isLoadingMore;
  final bool isConsuming;
  final bool isClearing;
  final bool isRefreshingFeed;
  final String? errorMessage;

  /// Одноразовый код уведомления для UI.
  /// Например: ai_provider_missing_fallback_popular.
  final String? fallbackNoticeCode;

  RecommendationItemVm? get currentItem => items.isEmpty ? null : items.first;

  bool get isFallbackToPopular =>
      selectedAlgorithmCode == 'ai_picks_v1' &&
          usedAlgorithmCode == 'popular_v1';

  RecommendationsState copyWith({
    RecommendationsStatus? status,
    RecommendationConfigVm? config,
    List<RecommendationItemVm>? items,
    List<String>? selectedTypeCodes,
    String? selectedAlgorithmCode,
    String? usedAlgorithmCode,
    int? nextOffset,
    bool clearNextOffset = false,
    bool? isLoadingMore,
    bool? isConsuming,
    bool? isClearing,
    bool? isRefreshingFeed,
    String? errorMessage,
    String? fallbackNoticeCode,
  }) {
    return RecommendationsState(
      status: status ?? this.status,
      config: config ?? this.config,
      items: items ?? this.items,
      selectedTypeCodes: selectedTypeCodes ?? this.selectedTypeCodes,
      selectedAlgorithmCode:
      selectedAlgorithmCode ?? this.selectedAlgorithmCode,
      usedAlgorithmCode: usedAlgorithmCode ?? this.usedAlgorithmCode,
      nextOffset: clearNextOffset ? null : (nextOffset ?? this.nextOffset),
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      isConsuming: isConsuming ?? this.isConsuming,
      isClearing: isClearing ?? this.isClearing,
      isRefreshingFeed: isRefreshingFeed ?? this.isRefreshingFeed,
      errorMessage: errorMessage,
      fallbackNoticeCode: fallbackNoticeCode,
    );
  }

  @override
  List<Object?> get props => [
    status,
    config,
    items,
    selectedTypeCodes,
    selectedAlgorithmCode,
    usedAlgorithmCode,
    nextOffset,
    isLoadingMore,
    isConsuming,
    isClearing,
    isRefreshingFeed,
    errorMessage,
    fallbackNoticeCode,
  ];
}