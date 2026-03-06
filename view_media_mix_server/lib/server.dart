import 'dart:math';

import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:serverpod_auth_idp_server/providers/email.dart';
import 'package:serverpod_auth_idp_server/providers/google.dart';

import 'src/admin/bootstrap_admin_user.dart';
import 'src/admin/register_admin_module.dart';
import 'src/core/auth/auth_verification_sender.dart';
import 'src/features/user_profile/services/user_profile_service.dart';
import 'src/generated/endpoints.dart';
import 'src/generated/protocol.dart';

Future<void> run(List<String> args) async {
  final pod = Serverpod(
    args,
    Protocol(),
    Endpoints(),
  );

  pod.initializeAuthServices(
    tokenManagerBuilders: [
      JwtConfigFromPasswords(),
    ],
    identityProviderBuilders: [
      EmailIdpConfigFromPasswords(
        sendRegistrationVerificationCode: sendRegistrationVerificationCode,
        sendPasswordResetVerificationCode: sendPasswordResetVerificationCode,
        passwordValidationFunction: AppPasswordPolicy.isValid,
        registrationVerificationCodeGenerator: _sixDigitCode,
        passwordResetVerificationCodeGenerator: _sixDigitCode,
      ),
      GoogleIdpConfigFromPasswords(),
    ],
    authUsersConfig: AuthUsersConfig(
      onAfterAuthUserCreated: (session, authUser, {required transaction}) async {
        await UserProfileService().createEmptyProfileForAuthUser(
          session,
          authUserId: authUser.id,
          transaction: transaction,
        );
      },
    ),
    userProfileConfig: UserProfileConfig(
      userImageGenerator: defaultUserImageGenerator,
    ),
  );

  await pod.start();

  registerAdminModule();
  await bootstrapAdminUserIfConfigured(pod);
}

String _sixDigitCode() {
  final random = Random.secure();
  return List.generate(6, (_) => random.nextInt(10)).join();
}