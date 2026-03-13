import 'package:serverpod/serverpod.dart';

import '../../../core/errors/app_error_codes.dart';
import '../../../core/i18n/locale_resolver.dart';
import '../../../core/media/media_url_resolver.dart';
import '../../../generated/protocol.dart';

import '../../home/repositories/home_feed_repository.dart';
import '../../policies/media_visibility_policy.dart';
import '../repositories/media_detail_repository.dart';

class MediaDetailService {
  MediaDetailService({
    MediaDetailRepository? repository,
    HomeFeedRepository? homeRepository,
    MediaVisibilityPolicy? visibilityPolicy,
  })  : _repository = repository ?? const MediaDetailRepository(),
        _homeRepository = homeRepository ?? const HomeFeedRepository(),
        _visibilityPolicy = visibilityPolicy ?? const MediaVisibilityPolicy();

  final MediaDetailRepository _repository;
  final HomeFeedRepository _homeRepository;
  final MediaVisibilityPolicy _visibilityPolicy;

  final LocaleResolver _localeResolver = LocaleResolver();
  final MediaUrlResolver _mediaUrlResolver = const MediaUrlResolver();

  Future<MediaDetailDto> getById(
      Session session,
      String mediaIdRaw, {
        String? localeOverride,
      }) async {
    final mediaId = _parseUuid(
      mediaIdRaw,
      code: AppErrorCodes.invalidMediaId,
      key: 'error.media.invalidId',
    );

    final locale = _normalizeLocale(localeOverride) ??
        _normalizeLocale(_localeResolver.resolve(session, fallback: 'ru')) ??
        'ru';

    final media = await _repository.loadMedia(session, mediaId);
    if (media == null || media.id == null || media.mediaTypeId == null) {
      throw AppApiException(
        code: AppErrorCodes.invalidMediaId,
        messageKey: 'error.media.notFound',
      );
    }

    final userContext = await _homeRepository.loadUserContext(session);

    final bundle = await _homeRepository.loadBundle(
      session,
      mediaItems: [media],
      userProfileId: userContext.userProfileId,
      userCountryCode: userContext.countryCode,
    );

    final canView = _visibilityPolicy.canView(
      item: media,
      userContext: userContext,
      bundle: bundle,
    );

    if (!canView) {
      throw AppApiException(
        code: AppErrorCodes.invalidMediaId,
        messageKey: 'error.media.notFound',
      );
    }

    final mediaType = await _repository.loadMediaType(session, media.mediaTypeId!);
    if (mediaType == null || mediaType.id == null) {
      throw AppApiException(
        code: AppErrorCodes.invalidMediaId,
        messageKey: 'error.media.notFound',
      );
    }

    final mediaTypeTranslations = await _repository.loadMediaTypeTranslations(
      session,
      mediaType.id!,
    );

    final mediaTranslations = await _repository.loadMediaTranslations(
      session,
      media.id!,
    );

    final aliases = await _repository.loadAliases(
      session,
      media.id!,
    );

    final mediaGenres = await _repository.loadMediaGenres(
      session,
      media.id!,
    );

    final genreIds = mediaGenres
        .map((e) => e.genreId)
        .whereType<UuidValue>()
        .toSet();

    final genreById = await _repository.loadGenresByIds(session, genreIds);
    final genreTranslationsById =
    await _repository.loadGenreTranslationsByIds(session, genreIds);

    final externalLinks = await _repository.loadExternalLinks(session, media.id!);

    final visibleExternalLinks = _filterExternalLinksForCountry(
      externalLinks,
      userContext.countryCode,
    );

    final providerIds = visibleExternalLinks
        .map((e) => e.providerId)
        .whereType<UuidValue>()
        .toSet();

    final providerById =
    await _repository.loadProvidersByIds(session, providerIds);
    final providerTranslationsById =
    await _repository.loadProviderTranslationsByIds(session, providerIds);

    final myRating = userContext.userProfileId == null
        ? null
        : await _repository.loadMyRating(
      session,
      userProfileId: userContext.userProfileId!,
      mediaId: media.id!,
    );

    final rootCommentsCount = await _repository.countRootComments(
      session,
      media.id!,
    );

    final title = _pickMediaTitle(
      locale: locale,
      defaultLocale: media.defaultLocale,
      rows: mediaTranslations,
    );

    final originalTitle = _pickOriginalTitle(
      currentTitle: title,
      defaultLocale: media.defaultLocale,
      mediaTranslations: mediaTranslations,
      aliases: aliases,
    );

    final posterUrl = _mediaUrlResolver.resolve(
      media.posterUrl ?? bundle.firstFrameByMediaId[media.id!]?.imageUrl,
    ) ??
        '';

    final genres = <String>[];
    for (final link in mediaGenres.take(6)) {
      final genreId = link.genreId;
      if (genreId == null) continue;

      final genre = genreById[genreId];
      final translations = genreTranslationsById[genreId] ?? const [];

      genres.add(
        _pickGenreTitle(
          locale: locale,
          fallbackCode: genre?.code ?? '',
          rows: translations,
        ),
      );
    }

    final providerDtos = visibleExternalLinks
        .map((link) {
      final providerId = link.providerId;
      if (providerId == null) return null;

      final provider = providerById[providerId];
      final translations = providerTranslationsById[providerId] ?? const [];

      return MediaExternalLinkDto(
        providerCode: provider?.code ?? 'provider',
        providerName: _pickProviderTitle(
          locale: locale,
          fallbackCode: provider?.code ?? 'provider',
          rows: translations,
        ),
        url: link.url,
        label: link.label,
        countryCode: link.countryCode,
      );
    })
        .whereType<MediaExternalLinkDto>()
        .toList();

    final effectiveAge =
        bundle.countryPolicyByMediaId[media.id!]?.minAgeOverride ??
            media.defaultAgeRatingMin;

    return MediaDetailDto(
      id: media.id.toString(),
      title: title,
      originalTitle: originalTitle,
      mediaTypeCode: mediaType.code,
      mediaTypeName: _pickMediaTypeTitle(
        locale: locale,
        code: mediaType.code,
        rows: mediaTypeTranslations,
      ),
      posterUrl: posterUrl,
      trailerUrl: _mediaUrlResolver.resolve(media.trailerUrl),
      releaseYear: media.releaseYear,
      ageRatingMin: effectiveAge,
      averageRating: media.averageRating,
      ratingsCount: media.ratingsCount,
      commentsCount: rootCommentsCount,
      genres: genres,
      shortDescription: _pickShortDescription(
        locale: locale,
        defaultLocale: media.defaultLocale,
        rows: mediaTranslations,
      ),
      fullDescription: _pickFullDescription(
        locale: locale,
        defaultLocale: media.defaultLocale,
        rows: mediaTranslations,
      ),
      isFavorite: bundle.favoritesByMediaId[media.id!] ?? false,
      myRating: myRating?.score,
      externalLinks: providerDtos,
    );
  }

  List<MediaExternalLink> _filterExternalLinksForCountry(
      List<MediaExternalLink> rows,
      String? userCountryCode,
      ) {
    final normalizedCountry = userCountryCode?.trim().toUpperCase();

    if (rows.isEmpty) return const [];

    final exact = rows.where((row) {
      final linkCountry = row.countryCode?.trim().toUpperCase();
      if (linkCountry == null || linkCountry.isEmpty) return true;
      if (normalizedCountry == null || normalizedCountry.isEmpty) return false;
      return linkCountry == normalizedCountry;
    }).toList();

    if (exact.isNotEmpty) {
      exact.sort((a, b) {
        final aCountry = a.countryCode?.trim().toUpperCase();
        final bCountry = b.countryCode?.trim().toUpperCase();

        final aPriority = aCountry == normalizedCountry ? 0 : 1;
        final bPriority = bCountry == normalizedCountry ? 0 : 1;

        final countryCompare = aPriority.compareTo(bPriority);
        if (countryCompare != 0) return countryCompare;

        return a.sortOrder.compareTo(b.sortOrder);
      });

      return exact;
    }

    final fallback = List<MediaExternalLink>.from(rows)
      ..sort((a, b) => a.sortOrder.compareTo(b.sortOrder));

    return fallback;
  }

  String _pickMediaTitle({
    required String locale,
    required String defaultLocale,
    required List<MediaTranslation> rows,
  }) {
    MediaTranslation? preferred;
    MediaTranslation? fallback;
    MediaTranslation? first;

    final normalizedDefaultLocale = _normalizeLocale(defaultLocale);

    for (final row in rows) {
      first ??= row;

      if (_sameLocale(row.locale, locale)) {
        preferred = row;
      }

      if (normalizedDefaultLocale != null &&
          _sameLocale(row.locale, normalizedDefaultLocale)) {
        fallback = row;
      }
    }

    return preferred?.title ?? fallback?.title ?? first?.title ?? 'Untitled';
  }

  String? _pickOriginalTitle({
    required String currentTitle,
    required String defaultLocale,
    required List<MediaTranslation> mediaTranslations,
    required List<MediaAlias> aliases,
  }) {
    final alias = aliases.cast<MediaAlias?>().firstWhere(
          (e) => e?.isOriginal == true,
      orElse: () => null,
    );

    if (alias != null && alias.alias.trim().isNotEmpty) {
      final value = alias.alias.trim();
      if (value != currentTitle) return value;
    }

    final defaultTitle = _pickMediaTitle(
      locale: defaultLocale,
      defaultLocale: defaultLocale,
      rows: mediaTranslations,
    );

    if (defaultTitle != currentTitle) {
      return defaultTitle;
    }

    return null;
  }

  String? _pickShortDescription({
    required String locale,
    required String defaultLocale,
    required List<MediaTranslation> rows,
  }) {
    MediaTranslation? preferred;
    MediaTranslation? fallback;
    MediaTranslation? first;

    final normalizedDefaultLocale = _normalizeLocale(defaultLocale);

    for (final row in rows) {
      first ??= row;
      if (_sameLocale(row.locale, locale)) preferred = row;
      if (normalizedDefaultLocale != null &&
          _sameLocale(row.locale, normalizedDefaultLocale)) {
        fallback = row;
      }
    }

    return preferred?.shortDescription ??
        fallback?.shortDescription ??
        first?.shortDescription;
  }

  String? _pickFullDescription({
    required String locale,
    required String defaultLocale,
    required List<MediaTranslation> rows,
  }) {
    MediaTranslation? preferred;
    MediaTranslation? fallback;
    MediaTranslation? first;

    final normalizedDefaultLocale = _normalizeLocale(defaultLocale);

    for (final row in rows) {
      first ??= row;
      if (_sameLocale(row.locale, locale)) preferred = row;
      if (normalizedDefaultLocale != null &&
          _sameLocale(row.locale, normalizedDefaultLocale)) {
        fallback = row;
      }
    }

    return preferred?.fullDescription ??
        fallback?.fullDescription ??
        first?.fullDescription;
  }

  String _pickGenreTitle({
    required String locale,
    required String fallbackCode,
    required List<GenreTranslation> rows,
  }) {
    GenreTranslation? preferred;
    GenreTranslation? first;

    for (final row in rows) {
      first ??= row;
      if (_sameLocale(row.locale, locale)) preferred = row;
    }

    return preferred?.name ?? first?.name ?? fallbackCode;
  }

  String _pickMediaTypeTitle({
    required String locale,
    required String code,
    required List<MediaTypeTranslation> rows,
  }) {
    MediaTypeTranslation? preferred;
    MediaTypeTranslation? first;

    for (final row in rows) {
      first ??= row;
      if (_sameLocale(row.locale, locale)) preferred = row;
    }

    return preferred?.name ?? first?.name ?? code;
  }

  String _pickProviderTitle({
    required String locale,
    required String fallbackCode,
    required List<ExternalProviderTranslation> rows,
  }) {
    ExternalProviderTranslation? preferred;
    ExternalProviderTranslation? first;

    for (final row in rows) {
      first ??= row;
      if (_sameLocale(row.locale, locale)) preferred = row;
    }

    return preferred?.name ?? first?.name ?? fallbackCode;
  }

  String? _normalizeLocale(String? value) {
    if (value == null) return null;
    final normalized = value.trim().toLowerCase();
    if (normalized.isEmpty) return null;
    return normalized.split(RegExp(r'[-_]')).first;
  }

  bool _sameLocale(String rowLocale, String targetLocale) {
    return _normalizeLocale(rowLocale) == _normalizeLocale(targetLocale);
  }

  UuidValue _parseUuid(
      String raw, {
        required String code,
        required String key,
      }) {
    try {
      return UuidValue.fromString(raw);
    } catch (_) {
      throw AppApiException(
        code: code,
        messageKey: key,
      );
    }
  }
}