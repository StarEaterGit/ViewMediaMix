import 'package:equatable/equatable.dart';

import '../../home/domain/home_models.dart';

class MediaDetailExternalLinkVm extends Equatable {
  const MediaDetailExternalLinkVm({
    required this.providerCode,
    required this.providerName,
    required this.url,
    this.label,
    this.countryCode,
  });

  final String providerCode;
  final String providerName;
  final String url;
  final String? label;
  final String? countryCode;

  @override
  List<Object?> get props => [
    providerCode,
    providerName,
    url,
    label,
    countryCode,
  ];
}

class MediaDetailVm extends Equatable {
  const MediaDetailVm({
    required this.id,
    required this.title,
    required this.mediaTypeCode,
    required this.mediaTypeName,
    required this.posterUrl,
    required this.ageRatingMin,
    required this.averageRating,
    required this.ratingsCount,
    required this.commentsCount,
    required this.genres,
    required this.isFavorite,
    required this.externalLinks,
    this.originalTitle,
    this.trailerUrl,
    this.releaseYear,
    this.shortDescription,
    this.fullDescription,
    this.myRating,
  });

  final String id;
  final String title;
  final String? originalTitle;
  final String mediaTypeCode;
  final String mediaTypeName;
  final String posterUrl;
  final String? trailerUrl;
  final int? releaseYear;
  final int ageRatingMin;
  final double averageRating;
  final int ratingsCount;
  final int commentsCount;
  final List<String> genres;
  final String? shortDescription;
  final String? fullDescription;
  final bool isFavorite;
  final int? myRating;
  final List<MediaDetailExternalLinkVm> externalLinks;

  @override
  List<Object?> get props => [
    id,
    title,
    originalTitle,
    mediaTypeCode,
    mediaTypeName,
    posterUrl,
    trailerUrl,
    releaseYear,
    ageRatingMin,
    averageRating,
    ratingsCount,
    commentsCount,
    genres,
    shortDescription,
    fullDescription,
    isFavorite,
    myRating,
    externalLinks,
  ];
}

class MediaDetailSimilarVm extends Equatable {
  const MediaDetailSimilarVm({
    required this.items,
    required this.usedMode,
    this.fallbackNoticeCode,
  });

  final List<MediaCardVm> items;

  /// Возможные значения с backend:
  /// - ai
  /// - fallback
  final String usedMode;

  /// Например:
  /// - ai_provider_missing
  /// - ai_provider_failed
  /// - ai_no_titles
  /// - ai_no_matches
  final String? fallbackNoticeCode;

  bool get isAi => usedMode == 'ai';
  bool get isFallback => usedMode != 'ai';

  @override
  List<Object?> get props => [
    items,
    usedMode,
    fallbackNoticeCode,
  ];
}