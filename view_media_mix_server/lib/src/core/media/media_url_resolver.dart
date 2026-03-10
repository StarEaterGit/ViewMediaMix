import 'package:serverpod/serverpod.dart';

class MediaUrlResolver {
  const MediaUrlResolver();

  String? resolve(String? storedValue) {
    if (storedValue == null || storedValue.trim().isEmpty) {
      return null;
    }

    final value = storedValue.trim();

    if (value.startsWith('http://') || value.startsWith('https://')) {
      return value;
    }

    final baseUrl = Serverpod.instance.getPassword('publicMediaBaseUrl');
    if (baseUrl == null || baseUrl.trim().isEmpty) {
      return value;
    }

    final normalizedBase =
    baseUrl.endsWith('/') ? baseUrl : '$baseUrl/';

    return '$normalizedBase$value';
  }
}