import 'dart:async';
import 'dart:convert';
import 'dart:io';

import '../../../generated/protocol.dart';

class AiRecommendationTitleClient {
  const AiRecommendationTitleClient();

  Future<List<String>> generateTitles({
    required AiProviderConfig config,
    required Map<String, String> secretJson,
    required String localeCode,
    required List<String> mediaTypeCodes,
    required List<Map<String, dynamic>> userTasteMedia,
    required List<String> alreadyRecommendedTitles,
    required int limit,
  }) async {
    final apiKey = secretJson['apiKey']?.trim();
    if (apiKey == null || apiKey.isEmpty) {
      throw AppApiException(
        code: 'ai_provider_invalid_secret',
        messageKey: 'error.ai.invalidSecret',
      );
    }

    final endpoint = switch (config.providerCode) {
      'openrouter' => Uri.parse('https://openrouter.ai/api/v1/chat/completions'),
      'openai' => Uri.parse('https://api.openai.com/v1/chat/completions'),
      _ => throw AppApiException(
        code: 'ai_provider_not_implemented',
        messageKey: 'error.ai.providerNotImplemented',
      ),
    };

    final payload = {
      'request_type': 'recommendation_titles_for_catalog_search',
      'app_locale': _normalizeLocale(localeCode) ?? 'ru',
      'media_type_codes': mediaTypeCodes,
      'limit': limit,
      'user_taste_media': userTasteMedia,
      'already_recommended_titles': alreadyRecommendedTitles,
      'task':
      'Return media titles that may fit the user taste. These titles will be searched in the app catalog later.',
    };

    final body = {
      'model': config.modelCode,
      'temperature': 0.25,
      'top_p': 0.9,
      'messages': [
        {
          'role': 'system',
          'content': _systemPrompt(),
        },
        {
          'role': 'user',
          'content': jsonEncode(payload),
        },
      ],
      'response_format': {
        'type': 'json_schema',
        'json_schema': {
          'name': 'recommendation_title_result',
          'strict': true,
          'schema': {
            'type': 'object',
            'properties': {
              'titles': {
                'type': 'array',
                'maxItems': limit,
                'items': {
                  'type': 'string',
                  'minLength': 1,
                  'maxLength': 120,
                },
              },
            },
            'required': ['titles'],
            'additionalProperties': false,
          },
        },
      },
    };

    try {
      return await _request(
        endpoint: endpoint,
        apiKey: apiKey,
        body: body,
        limit: limit,
      );
    } on _AiHttpException catch (e) {
      if (e.statusCode == 400 || e.statusCode == 422) {
        final fallbackBody = Map<String, dynamic>.from(body)
          ..remove('response_format');

        return _request(
          endpoint: endpoint,
          apiKey: apiKey,
          body: fallbackBody,
          limit: limit,
        );
      }

      throw AppApiException(
        code: 'ai_provider_request_failed',
        messageKey: 'error.ai.providerRequestFailed',
      );
    }
  }

  Future<List<String>> _request({
    required Uri endpoint,
    required String apiKey,
    required Map<String, dynamic> body,
    required int limit,
  }) async {
    final client = HttpClient()
      ..connectionTimeout = const Duration(seconds: 20);

    try {
      final request = await client.postUrl(endpoint);
      request.headers.contentType = ContentType.json;
      request.headers.set(HttpHeaders.authorizationHeader, 'Bearer $apiKey');

      if (endpoint.host.contains('openrouter.ai')) {
        request.headers.set('X-Title', 'ViewMediaMix');
      }

      request.write(jsonEncode(body));

      final response = await request.close().timeout(
        const Duration(seconds: 50),
      );

      final responseText = await utf8.decodeStream(response);

      if (response.statusCode < 200 || response.statusCode >= 300) {
        throw _AiHttpException(
          statusCode: response.statusCode,
          body: responseText,
        );
      }

      return _parseTitles(responseText, limit: limit);
    } on TimeoutException {
      throw AppApiException(
        code: 'ai_provider_request_failed',
        messageKey: 'error.ai.providerRequestFailed',
      );
    } on _AiHttpException {
      rethrow;
    } catch (_) {
      throw AppApiException(
        code: 'ai_provider_request_failed',
        messageKey: 'error.ai.providerRequestFailed',
      );
    } finally {
      client.close(force: true);
    }
  }

  List<String> _parseTitles(
      String responseText, {
        required int limit,
      }) {
    dynamic decoded;

    try {
      decoded = jsonDecode(responseText);
    } catch (_) {
      throw AppApiException(
        code: 'ai_provider_response_invalid',
        messageKey: 'error.ai.providerResponseInvalid',
      );
    }

    final content = _extractContent(decoded);
    final jsonObject = _extractJsonObject(content);

    final rawTitles = jsonObject['titles'];
    if (rawTitles is! List) {
      throw AppApiException(
        code: 'ai_provider_response_invalid',
        messageKey: 'error.ai.providerResponseInvalid',
      );
    }

    final result = <String>[];
    final seen = <String>{};

    for (final raw in rawTitles) {
      if (raw is! String) continue;

      final title = raw.trim();
      if (title.isEmpty) continue;

      final normalized = title.toLowerCase();
      if (!seen.add(normalized)) continue;

      result.add(title);

      if (result.length >= limit) break;
    }

    return result;
  }

  String _extractContent(dynamic decoded) {
    final choices = decoded is Map ? decoded['choices'] : null;

    if (choices is! List || choices.isEmpty) {
      throw AppApiException(
        code: 'ai_provider_response_invalid',
        messageKey: 'error.ai.providerResponseInvalid',
      );
    }

    final first = choices.first;
    if (first is! Map) {
      throw AppApiException(
        code: 'ai_provider_response_invalid',
        messageKey: 'error.ai.providerResponseInvalid',
      );
    }

    final message = first['message'];
    if (message is! Map) {
      throw AppApiException(
        code: 'ai_provider_response_invalid',
        messageKey: 'error.ai.providerResponseInvalid',
      );
    }

    final content = message['content'];

    if (content is String) return content;

    if (content is List) {
      return content
          .map((part) {
        if (part is Map && part['text'] is String) {
          return part['text'] as String;
        }
        return '';
      })
          .join('\n');
    }

    throw AppApiException(
      code: 'ai_provider_response_invalid',
      messageKey: 'error.ai.providerResponseInvalid',
    );
  }

  Map<String, dynamic> _extractJsonObject(String text) {
    final trimmed = text.trim();

    try {
      final decoded = jsonDecode(trimmed);
      if (decoded is Map<String, dynamic>) return decoded;
      if (decoded is Map) return Map<String, dynamic>.from(decoded);
    } catch (_) {
      // fallback ниже
    }

    final start = trimmed.indexOf('{');
    final end = trimmed.lastIndexOf('}');

    if (start < 0 || end <= start) {
      throw AppApiException(
        code: 'ai_provider_response_invalid',
        messageKey: 'error.ai.providerResponseInvalid',
      );
    }

    try {
      final decoded = jsonDecode(trimmed.substring(start, end + 1));
      if (decoded is Map<String, dynamic>) return decoded;
      if (decoded is Map) return Map<String, dynamic>.from(decoded);
    } catch (_) {
      throw AppApiException(
        code: 'ai_provider_response_invalid',
        messageKey: 'error.ai.providerResponseInvalid',
      );
    }

    throw AppApiException(
      code: 'ai_provider_response_invalid',
      messageKey: 'error.ai.providerResponseInvalid',
    );
  }

  String _systemPrompt() {
    return '''
You are an AI recommendation title generator for ViewMediaMix.

Task:
- Recommend existing real media titles that may fit the user's taste.
- The backend will search these titles in its own catalog.
- Return ONLY valid JSON.

Output format:
{"titles":["Title 1","Title 2"]}

Rules:
- Return only titles, no explanations.
- Do not return more than the requested limit.
- Respect media_type_codes.
- Do not repeat titles from already_recommended_titles.
- Use user_taste_media as taste signal.
- Prefer well-known exact titles that are likely to be searchable.
- Do not include years, comments, numbering, markdown, or extra text.
''';
  }

  String? _normalizeLocale(String? value) {
    if (value == null) return null;

    final normalized = value.trim().toLowerCase();
    if (normalized.isEmpty) return null;

    return normalized.split(RegExp(r'[-_]')).first;
  }
}

class _AiHttpException implements Exception {
  const _AiHttpException({
    required this.statusCode,
    required this.body,
  });

  final int statusCode;
  final String body;
}