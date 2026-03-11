import 'package:serverpod/serverpod.dart';

class HomeUserContext {
  const HomeUserContext({
    required this.userProfileId,
    required this.birthDate,
    required this.countryCode,
    required this.showSensitiveGenres,
  });

  const HomeUserContext.empty()
      : userProfileId = null,
        birthDate = null,
        countryCode = null,
        showSensitiveGenres = false;

  final UuidValue? userProfileId;
  final DateTime? birthDate;
  final String? countryCode;
  final bool showSensitiveGenres;
}