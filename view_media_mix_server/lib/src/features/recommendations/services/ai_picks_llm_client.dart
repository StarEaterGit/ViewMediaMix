import 'dart:async';
import 'dart:convert';
import 'dart:io';

import '../../../generated/protocol.dart';

class AiPicksTitleResult {
  const AiPicksTitleResult({
    required this.titles,
  });

  final List<String> titles;
}

class AiPicksLlmClient {
  const AiPicksLlmClient();

  Future<AiPicksTitleResult> generateTitles({
    required AiProviderConfig config,
    required Map<String, String> secretJson,
    required String localeCode,
    required List<String> requestedMediaTypeCodes,
    required List<Map<String, dynamic>> userTasteMedia,
    required List<String> alreadyRecommendedTitles,
    int titleCount = 20,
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
      'request_type': 'recommendation_title_generation',
      'app_locale': _normalizeLocale(localeCode) ?? 'ru',
      'requested_media_types': requestedMediaTypeCodes,
      'title_count': titleCount.clamp(1, 20),
      'user_taste_media': userTasteMedia,
      'already_recommended_titles': alreadyRecommendedTitles,
    };

    return _request(
      endpoint: endpoint,
      apiKey: apiKey,
      modelCode: config.modelCode,
      payload: payload,
      titleCount: titleCount.clamp(1, 20),
    );
  }

  Future<AiPicksTitleResult> _request({
    required Uri endpoint,
    required String apiKey,
    required String modelCode,
    required Map<String, dynamic> payload,
    required int titleCount,
  }) async {
    final body = {
      'model': modelCode,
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
          'name': 'ai_recommendation_titles',
          'strict': true,
          'schema': {
            'type': 'object',
            'properties': {
              'titles': {
                'type': 'array',
                'maxItems': titleCount,
                'items': {'type': 'string'},
              },
            },
            'required': ['titles'],
            'additionalProperties': false,
          },
        },
      },
    };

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
        throw AppApiException(
          code: 'ai_provider_request_failed',
          messageKey: 'error.ai.providerRequestFailed',
        );
      }

      return _parse(responseText, titleCount);
    } on TimeoutException {
      throw AppApiException(
        code: 'ai_provider_request_failed',
        messageKey: 'error.ai.providerRequestFailed',
      );
    } on AppApiException {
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

  AiPicksTitleResult _parse(String responseText, int titleCount) {
    final decoded = jsonDecode(responseText);

    final choices = decoded is Map ? decoded['choices'] : null;
    if (choices is! List || choices.isEmpty) {
      throw AppApiException(
        code: 'ai_provider_response_invalid',
        messageKey: 'error.ai.providerResponseInvalid',
      );
    }

    final message = choices.first['message'];
    final content = message is Map ? message['content'] : null;

    if (content is! String) {
      throw AppApiException(
        code: 'ai_provider_response_invalid',
        messageKey: 'error.ai.providerResponseInvalid',
      );
    }

    final object = jsonDecode(content.trim());

    final rawTitles = object is Map ? object['titles'] : null;
    if (rawTitles is! List) {
      throw AppApiException(
        code: 'ai_provider_response_invalid',
        messageKey: 'error.ai.providerResponseInvalid',
      );
    }

    final titles = <String>[];
    final seen = <String>{};

    for (final raw in rawTitles) {
      if (raw is! String) continue;

      final title = raw.trim();
      if (title.isEmpty) continue;

      final key = title.toLowerCase();
      if (!seen.add(key)) continue;

      titles.add(title);
      if (titles.length >= titleCount) break;
    }

    return AiPicksTitleResult(titles: titles);
  }

  String _systemPrompt() {
    return '''
You are an AI media recommendation agent.

Task:
- Analyze user_taste_media.
- Avoid titles from already_recommended_titles.
- Generate up to title_count real media titles that may fit the user.
- Respect requested_media_types.
- Return ONLY JSON:
{"titles":["title 1","title 2"]}

Rules:
- Return titles only, no ids.
- Do not explain.
- Do not include titles already recommended.
- Prefer well-known searchable titles.
- Titles must be real media names.
- If requested_media_types contains anime, return anime titles.
- If movie, return movies.
- If series, return series.
- If game, return games.
- If book, return books.
''';
  }

  String? _normalizeLocale(String? value) {
    if (value == null) return null;
    final normalized = value.trim().toLowerCase();
    if (normalized.isEmpty) return null;
    return normalized.split(RegExp(r'[-_]')).first;
  }
}