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
    this.config,
    this.nextOffset,
    this.isLoadingMore = false,
    this.isConsuming = false,
    this.isClearing = false,
    this.isRefreshingFeed = false,
    this.errorMessage,
  });

  const RecommendationsState.initial()
      : this(
    status: RecommendationsStatus.initial,
    items: const [],
    selectedTypeCodes: const [],
    selectedAlgorithmCode: '',
  );

  final RecommendationsStatus status;
  final RecommendationConfigVm? config;
  final List<RecommendationItemVm> items;
  final List<String> selectedTypeCodes;
  final String selectedAlgorithmCode;
  final int? nextOffset;
  final bool isLoadingMore;
  final bool isConsuming;
  final bool isClearing;
  final bool isRefreshingFeed;
  final String? errorMessage;

  RecommendationItemVm? get currentItem =>
      items.isEmpty ? null : items.first;

  RecommendationsState copyWith({
    RecommendationsStatus? status,
    RecommendationConfigVm? config,
    List<RecommendationItemVm>? items,
    List<String>? selectedTypeCodes,
    String? selectedAlgorithmCode,
    int? nextOffset,
    bool clearNextOffset = false,
    bool? isLoadingMore,
    bool? isConsuming,
    bool? isClearing,
    bool? isRefreshingFeed,
    String? errorMessage,
  }) {
    return RecommendationsState(
      status: status ?? this.status,
      config: config ?? this.config,
      items: items ?? this.items,
      selectedTypeCodes: selectedTypeCodes ?? this.selectedTypeCodes,
      selectedAlgorithmCode:
      selectedAlgorithmCode ?? this.selectedAlgorithmCode,
      nextOffset: clearNextOffset ? null : (nextOffset ?? this.nextOffset),
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      isConsuming: isConsuming ?? this.isConsuming,
      isClearing: isClearing ?? this.isClearing,
      isRefreshingFeed: isRefreshingFeed ?? this.isRefreshingFeed,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [
    status,
    config,
    items,
    selectedTypeCodes,
    selectedAlgorithmCode,
    nextOffset,
    isLoadingMore,
    isConsuming,
    isClearing,
    isRefreshingFeed,
    errorMessage,
  ];
}