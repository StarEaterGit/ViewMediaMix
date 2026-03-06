import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:serverpod_auth_idp_server/providers/email.dart';

Future<void> bootstrapAdminUserIfConfigured(Serverpod pod) async {
  final email = pod.getPassword('seedAdminEmail');
  final password = pod.getPassword('seedAdminPassword');

  if (email == null || email.trim().isEmpty) return;
  if (password == null || password.trim().isEmpty) return;

  final session = await Serverpod.instance.createSession();

  try {
    final emailAdmin = AuthServices.instance.emailIdp.admin;
    UuidValue? authUserId;

    final existingAccount = await emailAdmin.findAccount(
      session,
      email: email,
    );

    if (existingAccount == null) {
      final authUser = await AuthServices.instance.authUsers.create(session);
      authUserId = authUser.id;

      await emailAdmin.createEmailAuthentication(
        session,
        authUserId: authUserId,
        email: email,
        password: password,
      );

      session.log(
        'Seed admin account created for $email',
        level: LogLevel.info,
      );
    } else {
      authUserId = existingAccount.authUserId;
    }

    await AuthServices.instance.authUsers.update(
      session,
      authUserId: authUserId,
      scopes: {Scope.admin},
    );

    session.log(
      'Admin scope granted to $email',
      level: LogLevel.info,
    );
  } catch (e, st) {
    session.log(
      'Failed to bootstrap admin user: $e',
      level: LogLevel.error,
      exception: e,
      stackTrace: st,
    );
  } finally {
    await session.close();
  }
}