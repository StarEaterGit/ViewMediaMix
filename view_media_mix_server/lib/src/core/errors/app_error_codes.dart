abstract final class AppErrorCodes {
  static const unauthorized = 'unauthorized';
  static const profileNotFound = 'profile_not_found';
  static const nicknameInvalid = 'nickname_invalid';
  static const nicknameTaken = 'nickname_taken';
  static const countryInvalid = 'country_invalid';
  static const birthDateInvalid = 'birth_date_invalid';
  static const invalidMediaId = 'invalid_media_id';
  static const invalidListId = 'invalid_list_id';
  static const invalidRatingScore = 'invalid_rating_score';
  static const listNotFound = 'list_not_found';

  static const invalidListName = 'invalid_list_name';
  static const listNameTaken = 'list_name_taken';
  static const invalidCommentId = 'invalid_comment_id';
  static const commentNotFound = 'comment_not_found';
  static const commentForbidden = 'comment_forbidden';
  static const invalidCommentBody = 'invalid_comment_body';
  static const reviewAlreadyExists = 'review_already_exists';

  static const invalidRecommendationId = 'invalid_recommendation_id';
  static const recommendationNotFound = 'recommendation_not_found';
  //AI
  static const invalidAiConfigId = 'invalid_ai_config_id';
  static const aiConfigNotFound = 'ai_config_not_found';
  static const aiProviderUnsupported = 'ai_provider_unsupported';
  static const aiProviderInvalidSecret = 'ai_provider_invalid_secret';
  static const aiProviderTestFailed = 'ai_provider_test_failed';

  static const invalidAiMessage = 'invalid_ai_message';
  static const invalidAiSources = 'invalid_ai_sources';
  static const invalidAiResult = 'invalid_ai_result';
  static const aiProviderMissing = 'ai_provider_missing';
  static const aiProviderRequestFailed = 'ai_provider_request_failed';
  static const aiProviderResponseInvalid = 'ai_provider_response_invalid';
  static const aiProviderNotImplemented = 'ai_provider_not_implemented';
}