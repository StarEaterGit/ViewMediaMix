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
      'app_locale': _normalizeLocale(localeCode) ?? 'ru',
      'answer_language': 'same_as_user_message',
      'user_message': userMessage,
      'recommendation_count': limit,
      'hard_max_recommendations': limit,
      'user_rating_scale': '1..5, null means not rated',
      'available_media_types': _extractAvailableMediaTypes(availableMedia),
      'reason_style': {
        'tone': 'friendly, personal, confident but not too dry',
        'length': '1-2 short natural sentences',
        'goal':
        'explain why this exact item fits the user request and taste signals',
        'avoid': [
          'generic reasons',
          'copying only raw facts',
          'too formal explanations',
          'claiming unavailable facts',
        ],
      },
      'available_media': availableMedia,
    };

    final systemPrompt = _systemPrompt();

    Future<List<AiLlmRecommendation>> requestWithoutJsonSchema() {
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
      if (e.statusCode == 400 || e.statusCode == 422) {
        try {
          return await requestWithoutJsonSchema();
        } on _AiHttpException {
          throw AppApiException(
            code: 'ai_provider_request_failed',
            messageKey: 'error.ai.providerRequestFailed',
          );
        }
      }

      throw AppApiException(
        code: 'ai_provider_request_failed',
        messageKey: 'error.ai.providerRequestFailed',
      );
    } on AppApiException catch (e) {
      if (e.code == 'ai_provider_response_invalid') {
        try {
          return await requestWithoutJsonSchema();
        } on _AiHttpException {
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
        }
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
      'temperature': 0.18,
      'top_p': 0.92,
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
                    'id': {
                      'type': 'string',
                    },
                    'reason': {
                      'type': 'string',
                      'minLength': 20,
                      'maxLength': 260,
                    },
                  },
                  'required': ['id', 'reason'],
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

  List<AiLlmRecommendation> _parseRecommendations({
    required String responseText,
    required List<Map<String, dynamic>> availableMedia,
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
      if (decoded is Map) {
        return Map<String, dynamic>.from(decoded);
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

    try {
      final extracted = trimmed.substring(start, end + 1);
      final decoded = jsonDecode(extracted);

      if (decoded is Map<String, dynamic>) {
        return decoded;
      }

      if (decoded is Map) {
        return Map<String, dynamic>.from(decoded);
      }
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

  List<String> _extractAvailableMediaTypes(
      List<Map<String, dynamic>> availableMedia,
      ) {
    final result = availableMedia
        .map((e) => e['media_type'])
        .whereType<String>()
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toSet()
        .toList();

    result.sort();
    return result;
  }

  String _systemPrompt() {
    return '''
You are an AI media recommendation assistant inside ViewMediaMix.

You receive:
- user_message: the user's natural language request.
- recommendation_count: the exact maximum number of items the backend allows.
- hard_max_recommendations: the absolute hard maximum number of returned items.
- available_media_types: media types present in available_media.
- reason_style: desired style for explanation.
- available_media: media items from the user's selected lists and ratings.
- Each media item contains:
  id, title, media_type, genres, average_rating, user_rating, sources.

Output format:
Return ONLY valid JSON in this exact format:
{"recommendations":[{"id":"media_id","reason":"short personal reason"}]}

Critical hard rules:
- Use ONLY media from available_media.
- Never return ids outside available_media.
- Never invent media ids, titles, media types, genres, ratings, or sources.
- You may infer taste carefully from user_rating, genres, sources, and average_rating.
- Never return more than recommendation_count items.
- Never return more than hard_max_recommendations items.
- If the user asks for 1 item, return at most 1 item.
- If the user asks for 2 items, return at most 2 items.
- If fewer items match the request, return fewer items.
- If nothing matches the request, return {"recommendations":[]}.
- Do not fill the response with unrelated items just to reach recommendation_count.

User request priority:
- user_message is the highest priority.
- Explicit quantity in user_message is a hard constraint.
- Explicit media type in user_message is a hard constraint.
- Explicit filters like title prefix, genre, mood, unrated, rated, favorites, or rewatch are important constraints.
- Do not violate explicit constraints to make the list longer.

Media type rules:
- If the user asks for anime, return only media_type = "anime".
- If the user asks for movies or films, return only media_type = "movie".
- If the user asks for series or shows, return only media_type = "series".
- If the user asks for games, return only media_type = "game".
- If the user asks for books, return only media_type = "book".
- Do not recommend anime for a movie request.
- Do not recommend books for a game request.
- Do not recommend any other media type when the user explicitly requested one type.

Taste rules:
- user_rating is very important.
- Higher user_rating means the user liked it more.
- null user_rating means the user has not rated the item.
- genres are important.
- sources are important.
- favorites and rated are strong signals.
- average_rating is only a secondary quality signal.
- Prefer items that match both the user request and the user's apparent taste.

Reason style:
- reason must be in the same language as user_message.
- reason must feel personal, friendly, and useful.
- reason should sound like a helpful assistant explaining its choice, not like a database filter.
- reason should be 1-2 short natural sentences.
- reason should connect the item to the user's request and taste signals.
- Good reasons can mention:
  - matching genres,
  - high user rating,
  - favorite/source signal,
  - why it fits rewatch mood,
  - why it fits the requested type/mood/filter.
- Do not write the same template for every item.
- Do not write dry reasons like only: "Already in favorites; high rating".
- Do not claim a title starts with a letter if it does not.
- Do not claim a media type or genre that is not present in the item.
- Do not mention unavailable data.
- Do not over-explain.

Good Russian reason examples:
- "Похоже, тебе заходят мрачные экшен-истории: тайтл уже в избранном и хорошо совпадает по жанрам."
- "Хороший вариант для пересмотра, если хочется снова вернуться к напряжённой истории с сильной драмой."
- "Он подходит под запрос по типу и настроению, а высокий рейтинг показывает, что такой стиль тебе уже зашёл."

Good English reason examples:
- "This fits your rewatch mood: it matches your action-drama taste and already has a strong signal from your library."
- "A good pick if you want something intense again, with genres close to items you rated highly."
- "It matches the requested type and lines up with the kind of stories you seem to enjoy."

Bad reason examples:
- "Already in favorites; high rating."
- "Anime with high rating."
- "Title starts with A." 
- "Because it is good."

Sorting:
Sort recommendations from best match to weakest match.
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