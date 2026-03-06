import '../../../generated/protocol.dart';
import '../../../core/errors/app_error_codes.dart';

abstract final class ProfileValidators {
  static String normalizeNickname(String value) {
    return value.trim().toLowerCase();
  }

  static void validateNickname(String value) {
    final trimmed = value.trim();

    if (trimmed.length < 3 || trimmed.length > 24) {
      throw AppApiException(
        code: AppErrorCodes.nicknameInvalid,
        messageKey: 'error.nickname.invalid_length',
      );
    }

    final pattern = RegExp(r'^[a-zA-Z0-9._]+$');
    if (!pattern.hasMatch(trimmed)) {
      throw AppApiException(
        code: AppErrorCodes.nicknameInvalid,
        messageKey: 'error.nickname.invalid_format',
      );
    }
  }

  static void validateCountryCode(String countryCode) {
    final normalized = countryCode.trim().toUpperCase();

    if (!RegExp(r'^[A-Z]{2}$').hasMatch(normalized)) {
      throw AppApiException(
        code: AppErrorCodes.countryInvalid,
        messageKey: 'error.country.invalid',
      );
    }
  }

  static void validateBirthDate(
      DateTime birthDate, {
        int minAge = 13,
        int maxAge = 120,
      }) {
    final now = DateTime.now().toUtc();
    final birth = birthDate.toUtc();

    if (birth.isAfter(now)) {
      throw AppApiException(
        code: AppErrorCodes.birthDateInvalid,
        messageKey: 'error.birth_date.in_future',
      );
    }

    final age = _calculateAge(birth, now);

    if (age < minAge || age > maxAge) {
      throw AppApiException(
        code: AppErrorCodes.birthDateInvalid,
        messageKey: 'error.birth_date.invalid_age',
        params: {
          'minAge': '$minAge',
          'maxAge': '$maxAge',
        },
      );
    }
  }

  static int _calculateAge(DateTime birthDate, DateTime now) {
    var age = now.year - birthDate.year;

    final hadBirthdayThisYear =
        now.month > birthDate.month ||
            (now.month == birthDate.month && now.day >= birthDate.day);

    if (!hadBirthdayThisYear) {
      age -= 1;
    }

    return age;
  }
}