import 'package:serverpod/serverpod.dart';

import '../features/ai_assistant/services/ai_assistant_service.dart';
import '../generated/protocol.dart';

class AiAssistantEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  final _service = AiAssistantService();

  Future<AiChatBootstrapDto> getBootstrap(
      Session session, {
        String? locale,
      }) {
    return _service.getBootstrap(
      session,
      localeOverride: locale,
    );
  }

  Future<AiChatResponse> chat(
      Session session,
      AiChatRequest input, {
        String? locale,
      }) {
    return _service.chat(
      session,
      input,
      localeOverride: locale,
    );
  }

  Future<AiSimilarMediaResponseDto> getSimilarMedia(
      Session session,
      String mediaId, {
        String? locale,
      }) {
    return _service.getSimilarMedia(
      session,
      mediaId: mediaId,
      localeOverride: locale,
    );
  }

  Future<void> saveResultAsList(
      Session session,
      SaveAiChatResultRequest input,
      ) {
    return _service.saveResultAsList(
      session,
      input,
    );
  }
}