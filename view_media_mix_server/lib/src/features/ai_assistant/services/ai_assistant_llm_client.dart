import 'dart:async';
import 'dart:convert';
import 'dart:io';

import '../../../generated/protocol.dart';

class AiLlmRecommendation {
  const AiLlmRecommendation({
    required this.id,
    this.reason,
  });

  final String id;
  final String? reason;
}

class AiAssistantLlmClient {
  const AiAssistantLlmClient();

  Future<List<AiLlmRecommendation>> recommend({
    required AiProviderConfig config,
    required Map<String, String> secretJson,
    required String userMessage,
    required String localeCode,
    required int limit,
    required List<Map<String, dynamic>> availableMedia,
  }) async {
    if (availableMedia.isEmpty) {
      return const [];
    }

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
      'request_type': 'media_recommendation_from_user_library',
      'language': _normalizeLocale(localeCode) == 'en' ? 'en' : 'ru',
      'user_message': userMessage,
      'recommendation_count': limit,
      'available_media': availableMedia,
    };

    final systemPrompt = _systemPrompt(localeCode);

    try {
      return await _request(
        endpoint: endpoint,
        apiKey: apiKey,
        modelCode: config.modelCode,
        systemPrompt: systemPrompt,
        payload: payload,
        limit: limit,
        availableMedia: availableMedia,
        useJsonSchema: true,
      );
    } on _AiHttpException catch (e) {
      // Некоторые free модели/провайдеры могут не принять response_format.
      // Тогда один раз повторяем без json_schema, но всё равно валидируем ответ сервером.
      if (e.statusCode == 400 || e.statusCode == 422) {
        return _request(
          endpoint: endpoint,
          apiKey: apiKey,
          modelCode: config.modelCode,
          systemPrompt: systemPrompt,
          payload: payload,
          limit: limit,
          availableMedia: availableMedia,
          useJsonSchema: false,
        );
      }

      rethrow;
    }
  }

  Future<List<AiLlmRecommendation>> _request({
    required Uri endpoint,
    required String apiKey,
    required String modelCode,
    required String systemPrompt,
    required Map<String, dynamic> payload,
    required int limit,
    required List<Map<String, dynamic>> availableMedia,
    required bool useJsonSchema,
  }) async {
    final body = <String, dynamic>{
      'model': modelCode,
      'temperature': 0.15,
      'messages': [
        {
          'role': 'system',
          'content': systemPrompt,
        },
        {
          'role': 'user',
          'content': jsonEncode(payload),
        },
      ],
    };

    if (useJsonSchema) {
      body['response_format'] = {
        'type': 'json_schema',
        'json_schema': {
          'name': 'media_recommendation_result',
          'strict': true,
          'schema': {
            'type': 'object',
            'properties': {
              'recommendations': {
                'type': 'array',
                'maxItems': limit,
                'items': {
                  'type': 'object',
                  'properties': {
                    'id': {'type': 'string'},
                    'reason': {'type': 'string'},
                  },
                  'required': ['id'],
                  'additionalProperties': false,
                },
              },
            },
            'required': ['recommendations'],
            'additionalProperties': false,
          },
        },
      };
    }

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

      return _parseRecommendations(
        responseText: responseText,
        availableMedia: availableMedia,
        limit: limit,
      );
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

  List<AiLlmRecommendation> _parseRecommendations({
    required String responseText,
    required List<Map<String, dynamic>> availableMedia,
    required int limit,
  }) {
    final decoded = jsonDecode(responseText);

    final content = _extractContent(decoded);
    final jsonObject = _extractJsonObject(content);

    final recommendationsRaw = jsonObject['recommendations'];
    if (recommendationsRaw is! List) {
      throw AppApiException(
        code: 'ai_provider_response_invalid',
        messageKey: 'error.ai.providerResponseInvalid',
      );
    }

    final availableIds = availableMedia
        .map((e) => e['id'])
        .whereType<String>()
        .toSet();

    final result = <AiLlmRecommendation>[];
    final seen = <String>{};

    for (final raw in recommendationsRaw) {
      String? id;
      String? reason;

      if (raw is String) {
        id = raw;
      } else if (raw is Map) {
        final rawId = raw['id'];
        if (rawId is String) {
          id = rawId;
        }

        final rawReason = raw['reason'];
        if (rawReason is String && rawReason.trim().isNotEmpty) {
          reason = rawReason.trim();
        }
      }

      if (id == null) continue;
      if (!availableIds.contains(id)) continue;
      if (!seen.add(id)) continue;

      result.add(
        AiLlmRecommendation(
          id: id,
          reason: reason,
        ),
      );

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

    if (content is String) {
      return content;
    }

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
      if (decoded is Map<String, dynamic>) {
        return decoded;
      }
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

    final extracted = trimmed.substring(start, end + 1);
    final decoded = jsonDecode(extracted);

    if (decoded is! Map<String, dynamic>) {
      throw AppApiException(
        code: 'ai_provider_response_invalid',
        messageKey: 'error.ai.providerResponseInvalid',
      );
    }

    return decoded;
  }

  String _systemPrompt(String localeCode) {
    final isEn = _normalizeLocale(localeCode) == 'en';

    if (isEn) {
      return '''
You are an AI recommendation assistant inside ViewMediaMix.

Rules:
- Use ONLY media from available_media.
- Return ONLY valid JSON.
- Do not invent media ids, titles, types, genres, or reasons.
- The response format must be:
  {"recommendations":[{"id":"media_id","reason":"short reason"}]}
- recommendations must contain existing ids from available_media.
- Do not return ids outside available_media.
- Respect the user's request: media type, mood, "rewatch", "anime", "movie", etc.
- Prefer items that best match user taste signals: user_rating, genres, average rating, and source lists.
- Sort recommendations from best to weakest.
- reason must be short and useful.
''';
    }

    return '''
Ты — AI-помощник рекомендаций внутри ViewMediaMix.

Правила:
- Используй ТОЛЬКО медиа из available_media.
- Отвечай ТОЛЬКО валидным JSON.
- Не придумывай id, названия, типы, жанры или причины.
- Формат ответа строго:
  {"recommendations":[{"id":"media_id","reason":"короткая причина"}]}
- recommendations должен содержать только id, которые реально есть в available_media.
- Нельзя возвращать id вне available_media.
- Учитывай запрос пользователя: тип медиа, настроение, "пересмотреть", "аниме", "фильм" и т.д.
- Сильнее учитывай сигналы вкуса: user_rating, жанры, средний рейтинг и источники.
- Сортируй рекомендации от наиболее подходящей к менее подходящей.
- reason должен быть коротким и полезным.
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