import 'dart:async';
import 'dart:convert';
import 'dart:io';

import '../../../generated/protocol.dart';

class AiCatalogTitleClient {
  const AiCatalogTitleClient();

  Future<List<String>> generateCatalogTitles({
    required AiProviderConfig config,
    required Map<String, String> secretJson,
    required String userMessage,
    required String localeCode,
    required List<String> mediaTypeCodes,
    required List<Map<String, dynamic>> userTasteMedia,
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

    final safeLimit = limit.clamp(1, 25).toInt();

    final alreadyInLibraryTitles = userTasteMedia
        .map((item) => item['title'])
        .whereType<String>()
        .map((title) => title.trim())
        .where((title) => title.isNotEmpty)
        .toSet()
        .toList()
      ..sort();

    final payload = {
      'request_type': 'catalog_title_search_with_user_taste',
      'app_locale': _normalizeLocale(localeCode) ?? 'ru',
      'answer_language': 'same_as_user_message',
      'user_message': userMessage,
      'requested_media_type_codes': mediaTypeCodes,
      'title_count': safeLimit,
      'hard_max_titles': safeLimit,
      'user_rating_scale': '1..5, null means not rated',
      'user_taste_media': userTasteMedia,
      'already_in_user_library_titles': alreadyInLibraryTitles,
      'task':
      'Generate real existing media titles that match the user request and may fit the user taste. The backend will search these titles in its own catalog database.',
    };

    Future<List<String>> runRequest({
      required bool useJsonSchema,
    }) {
      return _request(
        endpoint: endpoint,
        apiKey: apiKey,
        body: _buildBody(
          modelCode: config.modelCode,
          payload: payload,
          safeLimit: safeLimit,
          useJsonSchema: useJsonSchema,
        ),
        limit: safeLimit,
      );
    }

    try {
      return await runRequest(useJsonSchema: true);
    } on _AiHttpException catch (e) {
      if (e.statusCode == 400 || e.statusCode == 422) {
        return _retryWithoutJsonSchema(runRequest);
      }

      throw AppApiException(
        code: 'ai_provider_request_failed',
        messageKey: 'error.ai.providerRequestFailed',
      );
    } on AppApiException catch (e) {
      if (e.code == 'ai_provider_response_invalid') {
        return _retryWithoutJsonSchema(runRequest);
      }

      rethrow;
    }
  }

  Future<List<String>> _retryWithoutJsonSchema(
      Future<List<String>> Function({
      required bool useJsonSchema,
      }) runRequest,
      ) async {
    try {
      return await runRequest(useJsonSchema: false);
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

  Map<String, dynamic> _buildBody({
    required String modelCode,
    required Map<String, dynamic> payload,
    required int safeLimit,
    required bool useJsonSchema,
  }) {
    final body = <String, dynamic>{
      'model': modelCode,
      'temperature': 0.28,
      'top_p': 0.92,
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
    };

    if (useJsonSchema) {
      body['response_format'] = {
        'type': 'json_schema',
        'json_schema': {
          'name': 'catalog_title_result',
          'strict': true,
          'schema': {
            'type': 'object',
            'properties': {
              'titles': {
                'type': 'array',
                'maxItems': safeLimit,
                'items': {
                  'type': 'string',
                  'minLength': 1,
                  'maxLength': 140,
                },
              },
            },
            'required': ['titles'],
            'additionalProperties': false,
          },
        },
      };
    }

    return body;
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
    final jsonValue = _extractJsonValue(content);

    final rawTitles = switch (jsonValue) {
      Map() => jsonValue['titles'],
      List() => jsonValue,
      _ => null,
    };

    if (rawTitles is! List) {
      throw AppApiException(
        code: 'ai_provider_response_invalid',
        messageKey: 'error.ai.providerResponseInvalid',
      );
    }

    final result = <String>[];
    final seen = <String>{};

    for (final raw in rawTitles) {
      String? value;

      if (raw is String) {
        value = raw;
      } else if (raw is Map && raw['title'] is String) {
        value = raw['title'] as String;
      }

      final title = value?.trim();
      if (title == null || title.isEmpty) continue;

      final key = _normalizeTitle(title);
      if (key.isEmpty) continue;
      if (!seen.add(key)) continue;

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

    if (message is Map) {
      final content = message['content'];

      if (content is String) {
        return content;
      }

      if (content is List) {
        final parts = content.map((part) {
          if (part is Map && part['text'] is String) {
            return part['text'] as String;
          }

          if (part is Map && part['content'] is String) {
            return part['content'] as String;
          }

          return '';
        }).join('\n');

        if (parts.trim().isNotEmpty) return parts;
      }
    }

    final text = first['text'];
    if (text is String && text.trim().isNotEmpty) {
      return text;
    }

    throw AppApiException(
      code: 'ai_provider_response_invalid',
      messageKey: 'error.ai.providerResponseInvalid',
    );
  }

  dynamic _extractJsonValue(String text) {
    final trimmed = text.trim();

    dynamic tryDecode(String value) {
      final decoded = jsonDecode(value);

      if (decoded is Map<String, dynamic>) return decoded;
      if (decoded is Map) return Map<String, dynamic>.from(decoded);
      if (decoded is List) return decoded;

      throw const FormatException('Unsupported JSON root');
    }

    try {
      return tryDecode(trimmed);
    } catch (_) {
      // fallback ниже
    }

    final fenceMatch = RegExp(
      r'```(?:json)?\s*([\s\S]*?)```',
      caseSensitive: false,
    ).firstMatch(trimmed);

    if (fenceMatch != null) {
      final fenced = fenceMatch.group(1)?.trim();

      if (fenced != null && fenced.isNotEmpty) {
        try {
          return tryDecode(fenced);
        } catch (_) {
          // fallback ниже
        }
      }
    }

    final objectStart = trimmed.indexOf('{');
    final objectEnd = trimmed.lastIndexOf('}');

    if (objectStart >= 0 && objectEnd > objectStart) {
      try {
        return tryDecode(trimmed.substring(objectStart, objectEnd + 1));
      } catch (_) {
        // fallback ниже
      }
    }

    final arrayStart = trimmed.indexOf('[');
    final arrayEnd = trimmed.lastIndexOf(']');

    if (arrayStart >= 0 && arrayEnd > arrayStart) {
      try {
        return tryDecode(trimmed.substring(arrayStart, arrayEnd + 1));
      } catch (_) {
        // ошибка ниже
      }
    }

    throw AppApiException(
      code: 'ai_provider_response_invalid',
      messageKey: 'error.ai.providerResponseInvalid',
    );
  }

  String _systemPrompt() {
    return '''
You are an AI media title generator for ViewMediaMix catalog search.

You receive:
- user_message: the user's natural language request.
- requested_media_type_codes: allowed media types.
- title_count: maximum number of titles to return.
- hard_max_titles: absolute hard maximum.
- user_taste_media: media from the user's library, favorites, lists, and ratings.
- already_in_user_library_titles: titles already known in the user's library.

Each user_taste_media item may contain:
id, title, media_type, genres, average_rating, user_rating, is_favorite, sources.

Task:
- Generate real existing media titles that may fit the user request.
- Use user_taste_media as taste signals.
- The backend will search returned titles in its own catalog database.
- Return only JSON.

Output:
{"titles":["Title 1","Title 2"]}

Hard rules:
- Return titles only, no explanations.
- Do not return more than title_count.
- Do not return more than hard_max_titles.
- Respect requested_media_type_codes.
- If requested_media_type_codes contains anime, return anime titles.
- If requested_media_type_codes contains movie, return movie titles.
- If requested_media_type_codes contains series, return series titles.
- If requested_media_type_codes contains game, return game titles.
- If requested_media_type_codes contains book, return book titles.
- Do not mix media types when the user explicitly requested one type.
- Prefer well-known exact English titles because the backend searches catalog titles.
- Do not include years unless the year is part of the official title.
- Do not include markdown.
- Do not invent fake titles.
- If nothing suitable can be suggested, return {"titles":[]}.

Taste rules:
- user_message is the highest priority.
- user_rating is a strong taste signal.
- is_favorite is a strong taste signal.
- sources show where the signal came from.
- genres are important.
- average_rating is secondary.
- Prefer titles close to media the user rated highly or favorited.
- Avoid titles already present in already_in_user_library_titles unless the user explicitly asks for rewatching, already watched media, or something from their own library.
- If the user asks "based on my taste", "based on my experience", or similar, strongly use user_taste_media.
- If user_taste_media is empty, rely only on user_message and requested_media_type_codes.

Sorting:
- Sort titles from strongest match to weakest match.
''';
  }

  String _normalizeTitle(String value) {
    return value
        .trim()
        .toLowerCase()
        .replaceAll(RegExp(r'[^\p{L}\p{N}\s]+', unicode: true), ' ')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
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