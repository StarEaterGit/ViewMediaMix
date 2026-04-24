import 'dart:convert';

class AiKeyCipher {
  AiKeyCipher();

  String encryptJson(Map<String, String> value) {
    final json = jsonEncode(value);
    return base64Encode(utf8.encode(json));
  }

  Map<String, String> decryptJson(String encryptedValue) {
    try {
      final decodedBytes = base64Decode(encryptedValue);
      final json = utf8.decode(decodedBytes);
      final decoded = jsonDecode(json);

      if (decoded is! Map) return const {};

      return decoded.map(
            (key, value) => MapEntry(
          key.toString(),
          value?.toString() ?? '',
        ),
      );
    } catch (_) {
      return const {};
    }
  }

  String? maskSecret(Map<String, String> secretJson) {
    if (secretJson.isEmpty) return null;

    final firstValue = secretJson.values.firstWhere(
          (e) => e.trim().isNotEmpty,
      orElse: () => '',
    );

    if (firstValue.isEmpty) return null;
    if (firstValue.length <= 8) return '••••••••';

    return '${firstValue.substring(0, 4)}••••${firstValue.substring(firstValue.length - 4)}';
  }
}