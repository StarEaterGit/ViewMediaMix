import 'package:serverpod/serverpod.dart';

import '../../../core/errors/app_error_codes.dart';
import '../../../core/i18n/locale_resolver.dart';
import '../../../generated/protocol.dart';
import '../validators/profile_validators.dart';

class UserProfileService {
  final LocaleResolver _localeResolver = LocaleResolver();

  Future<void> createEmptyProfileForAuthUser(
      Session session, {
        required UuidValue authUserId,
        required Transaction? transaction,
      }) async {
    final existing = await UserProfileExtra.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
      transaction: transaction,
    );

    if (existing != null) return;

    final now = DateTime.now().toUtc();

    await UserProfileExtra.db.insertRow(
      session,
      UserProfileExtra(
        authUserId: authUserId,
        preferredLocale: _localeResolver.resolve(session),
        isCompleted: false,
        createdAt: now,
        updatedAt: now,
      ),
      transaction: transaction,
    );
  }

  Future<AppBootstrap> buildBootstrap(Session session) async {
    final profile = await getMyProfile(session);
    final authUserId = _requireAuthUserId(session);

    return AppBootstrap(
      authUserId: authUserId.toString(),
      profileCompleted: _isProfileCompleted(profile),
      preferredLocale: profile.preferredLocale ?? 'en',
      nickname: profile.nickname,
      countryCode: profile.countryCode,
    );
  }

  Future<UserProfileExtra> getMyProfile(Session session) async {
    final authUserId = _requireAuthUserId(session);

    final profile = await UserProfileExtra.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );

    if (profile != null) return profile;

    final now = DateTime.now().toUtc();

    final inserted = await UserProfileExtra.db.insertRow(
      session,
      UserProfileExtra(
        authUserId: authUserId,
        preferredLocale: _localeResolver.resolve(session),
        isCompleted: false,
        createdAt: now,
        updatedAt: now,
      ),
    );

    return inserted;
  }

  CurrentUserProfile toCurrentUserProfile(UserProfileExtra profile) {
    return CurrentUserProfile(
      id: profile.id.toString(),
      authUserId: profile.authUserId.toString(),
      nickname: profile.nickname,
      countryCode: profile.countryCode,
      birthDate: profile.birthDate,
      preferredLocale: profile.preferredLocale,
      isCompleted: profile.isCompleted,
    );
  }

  Future<bool> isNicknameAvailable(
      Session session,
      String nickname, {
        UuidValue? ignoreAuthUserId,
      }) async {
    final normalized = ProfileValidators.normalizeNickname(nickname);

    final existing = await UserProfileExtra.db.findFirstRow(
      session,
      where: (t) => t.nicknameNormalized.equals(normalized),
    );

    if (existing == null) return true;
    if (ignoreAuthUserId != null && existing.authUserId == ignoreAuthUserId) {
      return true;
    }

    return false;
  }

  Future<CurrentUserProfile> completeProfile(
      Session session,
      CompleteProfileRequest input,
      ) async {
    final authUserId = _requireAuthUserId(session);

    ProfileValidators.validateNickname(input.nickname);
    ProfileValidators.validateCountryCode(input.countryCode);
    ProfileValidators.validateBirthDate(input.birthDate);

    final available = await isNicknameAvailable(
      session,
      input.nickname,
      ignoreAuthUserId: authUserId,
    );

    if (!available) {
      throw AppApiException(
        code: AppErrorCodes.nicknameTaken,
        messageKey: 'error.nickname.taken',
      );
    }

    final current = await getMyProfile(session);
    final now = DateTime.now().toUtc();

    final updated = current.copyWith(
      nickname: input.nickname.trim(),
      nicknameNormalized: ProfileValidators.normalizeNickname(input.nickname),
      countryCode: input.countryCode.trim().toUpperCase(),
      birthDate: input.birthDate.toUtc(),
      preferredLocale: (input.preferredLocale?.trim().isNotEmpty ?? false)
          ? input.preferredLocale!.trim().toLowerCase()
          : current.preferredLocale ?? _localeResolver.resolve(session),
      isCompleted: true,
      updatedAt: now,
    );

    await UserProfileExtra.db.updateRow(session, updated);

    return toCurrentUserProfile(updated);
  }

  bool _isProfileCompleted(UserProfileExtra profile) {
    if (profile.nickname == null || profile.nickname!.trim().isEmpty) {
      return false;
    }
    if (profile.countryCode == null || profile.countryCode!.trim().isEmpty) {
      return false;
    }
    if (profile.birthDate == null) {
      return false;
    }

    try {
      ProfileValidators.validateBirthDate(profile.birthDate!);
      return true;
    } catch (_) {
      return false;
    }
  }

  UuidValue _requireAuthUserId(Session session) {
    final userIdentifier = session.authenticated?.userIdentifier;

    if (userIdentifier == null || userIdentifier.trim().isEmpty) {
      throw AppApiException(
        code: AppErrorCodes.unauthorized,
        messageKey: 'error.auth.unauthorized',
      );
    }

    return UuidValue.fromString(userIdentifier);
  }
}