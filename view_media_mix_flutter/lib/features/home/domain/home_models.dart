import 'package:equatable/equatable.dart';

class HomeSectionVm extends Equatable {
  const HomeSectionVm({
    required this.code,
    required this.title,
    required this.items,
  });

  final String code;
  final String title;
  final List<MediaCardVm> items;

  @override
  List<Object?> get props => [code, title, items];
}

class MediaCardVm extends Equatable {
  const MediaCardVm({
    required this.id,
    required this.mediaTypeCode,
    required this.title,
    required this.imageUrl,
    required this.rating,
    required this.genres,
    this.trailerUrl,
    this.isFavorite = false,
  });

  final String id;
  final String mediaTypeCode;
  final String title;
  final String imageUrl;
  final double rating;
  final List<String> genres;
  final String? trailerUrl;
  final bool isFavorite;

  @override
  List<Object?> get props => [
    id,
    mediaTypeCode,
    title,
    imageUrl,
    rating,
    genres,
    trailerUrl,
    isFavorite,
  ];
}