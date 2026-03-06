import 'package:serverpod/serverpod.dart';

class LocaleResolver {
  static const _localeHeader = 'x-app-locale';

  String resolve(Session session, {String fallback = 'en'}) {
    final headerValue = session.request?.headers[_localeHeader]?.first;

    if (headerValue == null || headerValue.trim().isEmpty) {
      return fallback;
    }

    final normalized = headerValue.trim().toLowerCase();

    if (normalized.startsWith('ru')) return 'ru';
    if (normalized.startsWith('en')) return 'en';

    return fallback;
  }
}