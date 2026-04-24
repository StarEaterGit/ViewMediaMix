import 'package:serverpod/serverpod.dart';

import '../../../core/errors/app_error_codes.dart';
import '../../../generated/protocol.dart';

class AiProviderConfigStore {
  const AiProviderConfigStore();

  Future<UserProfileExtra> requireCurrentProfile(Session session) async {
    final userIdentifier = session.authenticated?.userIdentifier;
    if (userIdentifier == null || userIdentifier.trim().isEmpty) {
      throw AppApiException(
        code: AppErrorCodes.unauthorized,
        messageKey: 'error.auth.unauthorized',
      );
    }

    final authUserId = UuidValue.fromString(userIdentifier);

    final profile = await UserProfileExtra.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );

    if (profile == null || profile.id == null) {
      throw AppApiException(
        code: AppErrorCodes.unauthorized,
        messageKey: 'error.auth.unauthorized',
      );
    }

    return profile;
  }

  Future<List<AiProviderConfig>> loadByUser(
      Session session,
      UuidValue userProfileId,
      ) {
    return AiProviderConfig.db.find(
      session,
      where: (t) => t.userProfileId.equals(userProfileId),
      orderBy: (t) => t.updatedAt,
      orderDescending: true,
    );
  }

  Future<AiProviderConfig?> loadOwnedById(
      Session session, {
        required UuidValue userProfileId,
        required UuidValue configId,
      }) {
    return AiProviderConfig.db.findFirstRow(
      session,
      where: (t) =>
      t.id.equals(configId) & t.userProfileId.equals(userProfileId),
    );
  }

  Future<AiProviderConfig> insert(
      Session session,
      AiProviderConfig row,
      ) {
    return AiProviderConfig.db.insertRow(session, row);
  }

  Future<AiProviderConfig> update(
      Session session,
      AiProviderConfig row,
      ) async {
    await AiProviderConfig.db.updateRow(session, row);
    return row;
  }

  Future<void> delete(
      Session session,
      AiProviderConfig row,
      ) {
    return AiProviderConfig.db.deleteRow(session, row);
  }

  Future<void> clearDefaultFlag(
      Session session, {
        required UuidValue userProfileId,
        UuidValue? ignoreConfigId,
      }) async {
    final rows = await AiProviderConfig.db.find(
      session,
      where: (t) => t.userProfileId.equals(userProfileId),
    );

    for (final row in rows) {
      if (row.id == null) continue;
      if (ignoreConfigId != null && row.id == ignoreConfigId) continue;
      if (!row.isDefault) continue;

      await AiProviderConfig.db.updateRow(
        session,
        row.copyWith(
          isDefault: false,
          updatedAt: DateTime.now().toUtc(),
        ),
      );
    }
  }
}