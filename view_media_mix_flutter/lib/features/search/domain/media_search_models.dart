import 'package:equatable/equatable.dart';

import '../../home/domain/home_models.dart';

enum SearchSortMode {
  popular,
  newest,
  rating,
}

extension SearchSortModeX on SearchSortMode {
  String get wire => switch (this) {
    SearchSortMode.popular => 'popular',
    SearchSortMode.newest => 'newest',
    SearchSortMode.rating => 'rating',
  };
}

class SearchFilterOptionVm extends Equatable {
  const SearchFilterOptionVm({
    required this.id,
    required this.code,
    required this.title,
  });

  final String id;
  final String code;
  final String title;

  @override
  List<Object?> get props => [id, code, title];
}

class SearchFiltersVm extends Equatable {
  const SearchFiltersVm({
    required this.mediaTypes,
    required this.genres,
    this.minReleaseYear,
    this.maxReleaseYear,
  });

  final List<SearchFilterOptionVm> mediaTypes;
  final List<SearchFilterOptionVm> genres;
  final int? minReleaseYear;
  final int? maxReleaseYear;

  @override
  List<Object?> get props => [
    mediaTypes,
    genres,
    minReleaseYear,
    maxReleaseYear,
  ];
}

class SearchSelectionVm extends Equatable {
  const SearchSelectionVm({
    this.mediaTypeCodes = const {},
    this.genreCodes = const {},
    this.releaseYearFrom,
    this.releaseYearTo,
    this.minRating,
    this.maxAgeRating,
  });

  const SearchSelectionVm.empty()
      : mediaTypeCodes = const {},
        genreCodes = const {},
        releaseYearFrom = null,
        releaseYearTo = null,
        minRating = null,
        maxAgeRating = null;

  final Set<String> mediaTypeCodes;
  final Set<String> genreCodes;
  final int? releaseYearFrom;
  final int? releaseYearTo;
  final double? minRating;
  final int? maxAgeRating;

  bool get hasActiveFilters =>
      mediaTypeCodes.isNotEmpty ||
          genreCodes.isNotEmpty ||
          releaseYearFrom != null ||
          releaseYearTo != null ||
          minRating != null ||
          maxAgeRating != null;

  SearchSelectionVm copyWith({
    Set<String>? mediaTypeCodes,
    Set<String>? genreCodes,
    int? releaseYearFrom,
    bool clearReleaseYearFrom = false,
    int? releaseYearTo,
    bool clearReleaseYearTo = false,
    double? minRating,
    bool clearMinRating = false,
    int? maxAgeRating,
    bool clearMaxAgeRating = false,
  }) {
    return SearchSelectionVm(
      mediaTypeCodes: mediaTypeCodes ?? this.mediaTypeCodes,
      genreCodes: genreCodes ?? this.genreCodes,
      releaseYearFrom:
      clearReleaseYearFrom ? null : releaseYearFrom ?? this.releaseYearFrom,
      releaseYearTo:
      clearReleaseYearTo ? null : releaseYearTo ?? this.releaseYearTo,
      minRating: clearMinRating ? null : minRating ?? this.minRating,
      maxAgeRating:
      clearMaxAgeRating ? null : maxAgeRating ?? this.maxAgeRating,
    );
  }

  @override
  List<Object?> get props => [
    mediaTypeCodes,
    genreCodes,
    releaseYearFrom,
    releaseYearTo,
    minRating,
    maxAgeRating,
  ];
}

class SearchResultVm extends Equatable {
  const SearchResultVm({
    required this.id,
    required this.mediaTypeCode,
    required this.title,
    required this.imageUrl,
    required this.rating,
    required this.genres,
    required this.isFavorite,
    required this.ageRatingMin,
    this.trailerUrl,
    this.releaseYear,
  });

  final String id;
  final String mediaTypeCode;
  final String title;
  final String imageUrl;
  final String? trailerUrl;
  final double rating;
  final List<String> genres;
  final bool isFavorite;
  final int? releaseYear;
  final int ageRatingMin;

  MediaCardVm toMediaCardVm() {
    return MediaCardVm(
      id: id,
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
    id,
    mediaTypeCode,
    title,
    imageUrl,
    trailerUrl,
    rating,
    genres,
    isFavorite,
    releaseYear,
    ageRatingMin,
  ];
}