import 'package:serverpod/serverpod.dart';

import '../../../generated/protocol.dart';

class HomeFeedBundle {
  const HomeFeedBundle({
    required this.translationsByMediaId,
    required this.firstFrameByMediaId,
    required this.mediaGenresByMediaId,
    required this.genreById,
    required this.genreTranslationsByGenreId,
    required this.favoritesByMediaId,
    required this.hiddenByMediaId,
    required this.countryPolicyByMediaId,
  });

  const HomeFeedBundle.empty()
      : translationsByMediaId = const {},
        firstFrameByMediaId = const {},
        mediaGenresByMediaId = const {},
        genreById = const {},
        genreTranslationsByGenreId = const {},
        favoritesByMediaId = const {},
        hiddenByMediaId = const {},
        countryPolicyByMediaId = const {};

  final Map<UuidValue, List<MediaTranslation>> translationsByMediaId;
  final Map<UuidValue, MediaFrame> firstFrameByMediaId;
  final Map<UuidValue, List<MediaGenre>> mediaGenresByMediaId;
  final Map<UuidValue, Genre> genreById;
  final Map<UuidValue, List<GenreTranslation>> genreTranslationsByGenreId;
  final Map<UuidValue, bool> favoritesByMediaId;
  final Map<UuidValue, bool> hiddenByMediaId;
  final Map<UuidValue, MediaCountryPolicy> countryPolicyByMediaId;
}