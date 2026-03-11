
import '../../generated/catalog/media_item.dart';
import '../home/models/home_feed_bundle.dart';
import '../home/models/home_user_context.dart';

class MediaVisibilityPolicy {
  const MediaVisibilityPolicy();

  bool canView({
    required MediaItem item,
    required HomeUserContext userContext,
    required HomeFeedBundle bundle,
  }) {
    final itemId = item.id;
    if (itemId == null) return false;

    if (!item.isPublished) {
      return false;
    }

    if (bundle.hiddenByMediaId[itemId] == true) {
      return false;
    }

    final countryPolicy = bundle.countryPolicyByMediaId[itemId];
    if (countryPolicy?.isBlocked == true) {
      return false;
    }

    final effectiveMinAge =
        countryPolicy?.minAgeOverride ?? item.defaultAgeRatingMin;

    final userAge = _calculateAge(userContext.birthDate);
    if (effectiveMinAge > 0 && (userAge == null || userAge < effectiveMinAge)) {
      return false;
    }

    final links = bundle.mediaGenresByMediaId[itemId] ?? const [];
    final hasSensitiveGenre = links.any((link) {
      final genreId = link.genreId;
      if (genreId == null) return false;
      return bundle.genreById[genreId]?.isSensitiveGenre ?? false;
    });

    if (hasSensitiveGenre) {
      if (userAge == null || userAge < 18) {
        return false;
      }
      if (!userContext.showSensitiveGenres) {
        return false;
      }
    }

    return true;
  }

  int? _calculateAge(DateTime? birthDate) {
    if (birthDate == null) return null;

    final now = DateTime.now().toUtc();
    int age = now.year - birthDate.year;

    final hadBirthdayThisYear = (now.month > birthDate.month) ||
        (now.month == birthDate.month && now.day >= birthDate.day);

    if (!hadBirthdayThisYear) {
      age -= 1;
    }

    return age;
  }
}