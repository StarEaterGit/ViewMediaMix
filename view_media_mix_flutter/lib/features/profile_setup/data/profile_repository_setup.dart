import 'package:view_media_mix_client/view_media_mix_client.dart';

import '../../../core/client/serverpod_client_factory.dart';

class ProfileRepositorySetup {
  ProfileRepositorySetup(this._clientFactory);

  final ServerpodClientFactory _clientFactory;

  Future<bool> isNicknameAvailable(String nickname) {
    return _clientFactory.client.nickname.isAvailable(nickname);
  }

  Future<CurrentUserProfile> completeProfile({
    required String nickname,
    required String countryCode,
    required DateTime birthDate,
    required String preferredLocale,
  }) {
    return _clientFactory.client.profile.completeProfile(
      CompleteProfileRequest(
        nickname: nickname,
        countryCode: countryCode,
        birthDate: birthDate,
        preferredLocale: preferredLocale,
      ),
    );
  }
}