import 'package:equatable/equatable.dart';

import '../../home/domain/home_models.dart';

class RecommendationAlgorithmVm extends Equatable {
  const RecommendationAlgorithmVm({
    required this.code,
    required this.title,
  });

  final String code;
  final String title;

  @override
  List<Object?> get props => [code, title];
}

class RecommendationTypeVm extends Equatable {
  const RecommendationTypeVm({
    required this.code,
    required this.title,
  });

  final String code;
  final String title;

  @override
  List<Object?> get props => [code, title];
}

class RecommendationConfigVm extends Equatable {
  const RecommendationConfigVm({
    required this.algorithms,
    required this.mediaTypes,
    required this.defaultAlgorithm,
  });

  final List<RecommendationAlgorithmVm> algorithms;
  final List<RecommendationTypeVm> mediaTypes;
  final String defaultAlgorithm;

  @override
  List<Object?> get props => [
    algorithms,
    mediaTypes,
    defaultAlgorithm,
  ];
}

class RecommendationItemVm extends Equatable {
  const RecommendationItemVm({
    required this.recommendationId,
    required this.mediaId,
    required this.mediaTypeCode,
    required this.title,
    required this.imageUrl,
    required this.rating,
    required this.genres,
    this.trailerUrl,
    this.isFavorite = false,
    this.reasonCode,
  });

  final String recommendationId;
  final String mediaId;
  final String mediaTypeCode;
  final String title;
  final String imageUrl;
  final double rating;
  final List<String> genres;
  final String? trailerUrl;
  final bool isFavorite;
  final String? reasonCode;

  MediaCardVm toMediaCardVm() {
    return MediaCardVm(
      id: mediaId,
      mediaTypeCode: mediaTypeCode,
      title: title,
      imageUrl: imageUrl,
      trailerUrl: trailerUrl,
      rating: rating,
      genres: genres,
      isFavorite: isFavorite,
    );
  }

  @override
  List<Object?> get props => [
    recommendationId,
    mediaId,
    mediaTypeCode,
    title,
    imageUrl,
    rating,
    genres,
    trailerUrl,
    isFavorite,
    reasonCode,
  ];
}