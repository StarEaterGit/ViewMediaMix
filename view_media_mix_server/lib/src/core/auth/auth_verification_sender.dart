import 'package:serverpod/serverpod.dart';

import '../email/auth_email_templates.dart';
import '../email/smtp_email_sender.dart';
import '../i18n/locale_resolver.dart';

Future<void> sendRegistrationVerificationCode(
    Session session, {
      required UuidValue accountRequestId,
      required String email,
      required Transaction? transaction,
      required String verificationCode,
    }) async {
  final locale = LocaleResolver().resolve(session, fallback: 'en');
  final appName = _resolveAppName();

  final template = AuthEmailTemplates.registrationVerification(
    locale: locale,
    code: verificationCode,
    appName: appName,
  );

  await _sendOrFallback(
    session: session,
    toEmail: email,
    subject: template.subject,
    text: template.text,
    html: template.html,
    code: verificationCode,
    purpose: 'registration',
    locale: locale,
  );
}

Future<void> sendPasswordResetVerificationCode(
    Session session, {
      required String email,
      required UuidValue passwordResetRequestId,
      required Transaction? transaction,
      required String verificationCode,
    }) async {
  final locale = LocaleResolver().resolve(session, fallback: 'en');
  final appName = _resolveAppName();

  final template = AuthEmailTemplates.passwordReset(
    locale: locale,
    code: verificationCode,
    appName: appName,
  );

  await _sendOrFallback(
    session: session,
    toEmail: email,
    subject: template.subject,
    text: template.text,
    html: template.html,
    code: verificationCode,
    purpose: 'password_reset',
    locale: locale,
  );
}

Future<void> _sendOrFallback({
  required Session session,
  required String toEmail,
  required String subject,
  required String text,
  required String html,
  required String code,
  required String purpose,
  required String locale,
}) async {
  if (!SmtpEmailSender.isConfigured()) {
    session.log(
      'SMTP is not configured. Fallback auth code for $toEmail '
          '(purpose=$purpose, locale=$locale): $code',
      level: LogLevel.warning,
    );
    return;
  }

  final sender = SmtpEmailSender.fromPasswords();

  await sender.send(
    session: session,
    toEmail: toEmail,
    subject: subject,
    text: text,
    html: html,
  );
}

String _resolveAppName() {
  final value = Serverpod.instance.getPassword('smtpFromName');
  if (value == null || value.trim().isEmpty) {
    return 'ViewMediaMix';
  }
  return value.trim();
}

abstract final class AppPasswordPolicy {
  static bool isValid(String password) {
    if (password.length < 8) return false;

    final hasUppercase = password.contains(RegExp(r'[A-Z]'));
    final hasLowercase = password.contains(RegExp(r'[a-z]'));
    final hasDigit = password.contains(RegExp(r'[0-9]'));

    return hasUppercase && hasLowercase && hasDigit;
  }
}