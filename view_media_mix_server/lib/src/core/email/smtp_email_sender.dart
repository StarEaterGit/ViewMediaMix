import 'package:mailer/mailer.dart' as mailer;
import 'package:mailer/smtp_server.dart';
import 'package:serverpod/serverpod.dart';

class SmtpEmailSender {
  SmtpEmailSender({
    required this.host,
    required this.port,
    required this.username,
    required this.password,
    required this.fromEmail,
    required this.fromName,
    required this.useSsl,
  });

  final String host;
  final int port;
  final String username;
  final String password;
  final String fromEmail;
  final String fromName;
  final bool useSsl;

  static bool isConfigured() {
    final pod = Serverpod.instance;

    bool hasValue(String key) {
      final value = pod.getPassword(key);
      return value != null && value.trim().isNotEmpty;
    }

    return hasValue('smtpHost') &&
        hasValue('smtpPort') &&
        hasValue('smtpUsername') &&
        hasValue('smtpPassword');
  }

  factory SmtpEmailSender.fromPasswords() {
    final pod = Serverpod.instance;

    String requireValue(String key) {
      final value = pod.getPassword(key);
      if (value == null || value.trim().isEmpty) {
        throw StateError('Missing passwords.yaml key: $key');
      }
      return value.trim();
    }

    final host = requireValue('smtpHost');
    final port = int.tryParse(requireValue('smtpPort')) ?? 465;
    final username = requireValue('smtpUsername');
    final password = requireValue('smtpPassword');

    final fromEmailRaw = pod.getPassword('smtpFromEmail');
    final fromNameRaw = pod.getPassword('smtpFromName');
    final useSslRaw = pod.getPassword('smtpUseSsl');

    return SmtpEmailSender(
      host: host,
      port: port,
      username: username,
      password: password,
      fromEmail: (fromEmailRaw == null || fromEmailRaw.trim().isEmpty)
          ? username
          : fromEmailRaw.trim(),
      fromName: (fromNameRaw == null || fromNameRaw.trim().isEmpty)
          ? 'ViewMediaMix'
          : fromNameRaw.trim(),
      useSsl: (useSslRaw ?? 'true').trim().toLowerCase() == 'true',
    );
  }

  Future<void> send({
    required Session session,
    required String toEmail,
    required String subject,
    required String text,
    required String html,
  }) async {
    final smtpServer = SmtpServer(
      host,
      port: port,
      username: username,
      password: password,
      ssl: useSsl,
    );

    final message = mailer.Message()
      ..from = mailer.Address(fromEmail, fromName)
      ..recipients.add(toEmail)
      ..subject = subject
      ..text = text
      ..html = html;

    try {
      final report = await mailer.send(message, smtpServer);
      session.log(
        'SMTP mail sent to $toEmail: $report',
        level: LogLevel.info,
      );
    } catch (e, st) {
      session.log(
        'SMTP mail send failed to $toEmail: $e',
        level: LogLevel.error,
        exception: e,
        stackTrace: st,
      );
      rethrow;
    }
  }
}