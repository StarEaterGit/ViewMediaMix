class AuthEmailContent {
  const AuthEmailContent({
    required this.subject,
    required this.text,
    required this.html,
  });

  final String subject;
  final String text;
  final String html;
}

abstract final class AuthEmailTemplates {
  static AuthEmailContent registrationVerification({
    required String locale,
    required String code,
    required String appName,
  }) {
    switch (_normalizeLocale(locale)) {
      case 'ru':
        return AuthEmailContent(
          subject: 'Подтверждение регистрации — $appName',
          text: '''
Ваш код подтверждения: $code

Если это были не вы, просто проигнорируйте это письмо.
''',
          html: '''
<div style="font-family: Arial, sans-serif; line-height: 1.6; color: #111827;">
  <h2 style="margin: 0 0 16px;">$appName</h2>
  <p>Спасибо за регистрацию.</p>
  <p>Ваш код подтверждения:</p>
  <div style="font-size: 28px; font-weight: 700; letter-spacing: 4px; margin: 12px 0 20px;">
    $code
  </div>
  <p>Если это были не вы, просто проигнорируйте это письмо.</p>
</div>
''',
        );

      case 'en':
      default:
        return AuthEmailContent(
          subject: 'Registration verification — $appName',
          text: '''
Your verification code: $code

If this was not you, just ignore this email.
''',
          html: '''
<div style="font-family: Arial, sans-serif; line-height: 1.6; color: #111827;">
  <h2 style="margin: 0 0 16px;">$appName</h2>
  <p>Thanks for signing up.</p>
  <p>Your verification code:</p>
  <div style="font-size: 28px; font-weight: 700; letter-spacing: 4px; margin: 12px 0 20px;">
    $code
  </div>
  <p>If this was not you, just ignore this email.</p>
</div>
''',
        );
    }
  }

  static AuthEmailContent passwordReset({
    required String locale,
    required String code,
    required String appName,
  }) {
    switch (_normalizeLocale(locale)) {
      case 'ru':
        return AuthEmailContent(
          subject: 'Сброс пароля — $appName',
          text: '''
Ваш код для сброса пароля: $code

Если вы не запрашивали сброс пароля, просто проигнорируйте это письмо.
''',
          html: '''
<div style="font-family: Arial, sans-serif; line-height: 1.6; color: #111827;">
  <h2 style="margin: 0 0 16px;">$appName</h2>
  <p>Вы запросили сброс пароля.</p>
  <p>Ваш код:</p>
  <div style="font-size: 28px; font-weight: 700; letter-spacing: 4px; margin: 12px 0 20px;">
    $code
  </div>
  <p>Если вы не запрашивали сброс пароля, просто проигнорируйте это письмо.</p>
</div>
''',
        );

      case 'en':
      default:
        return AuthEmailContent(
          subject: 'Password reset — $appName',
          text: '''
Your password reset code: $code

If you did not request a password reset, just ignore this email.
''',
          html: '''
<div style="font-family: Arial, sans-serif; line-height: 1.6; color: #111827;">
  <h2 style="margin: 0 0 16px;">$appName</h2>
  <p>You requested a password reset.</p>
  <p>Your code:</p>
  <div style="font-size: 28px; font-weight: 700; letter-spacing: 4px; margin: 12px 0 20px;">
    $code
  </div>
  <p>If you did not request a password reset, just ignore this email.</p>
</div>
''',
        );
    }
  }

  static String _normalizeLocale(String locale) {
    final value = locale.trim().toLowerCase();
    if (value.startsWith('ru')) return 'ru';
    return 'en';
  }
}