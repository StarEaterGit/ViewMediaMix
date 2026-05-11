/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _i1;
import 'ai/dto/ai_chat_bootstrap_dto.dart' as _i2;
import 'ai/dto/ai_chat_request.dart' as _i3;
import 'ai/dto/ai_chat_response.dart' as _i4;
import 'ai/dto/ai_chat_result_item_dto.dart' as _i5;
import 'ai/dto/ai_chat_source_dto.dart' as _i6;
import 'ai/dto/ai_provider_config_dto.dart' as _i7;
import 'ai/dto/ai_provider_descriptor.dart' as _i8;
import 'ai/dto/ai_provider_field_descriptor.dart' as _i9;
import 'ai/dto/ai_provider_settings_bundle.dart' as _i10;
import 'ai/dto/ai_similar_media_response_dto.dart' as _i11;
import 'ai/dto/delete_ai_provider_config_request.dart' as _i12;
import 'ai/dto/save_ai_chat_result_request.dart' as _i13;
import 'ai/dto/save_ai_provider_config_request.dart' as _i14;
import 'ai/dto/test_ai_provider_config_request.dart' as _i15;
import 'ai/dto/test_ai_provider_config_result_dto.dart' as _i16;
import 'catalog/dto/add_media_to_list_request.dart' as _i17;
import 'catalog/dto/library_bucket_dto.dart' as _i18;
import 'catalog/dto/library_media_page_dto.dart' as _i19;
import 'catalog/dto/library_overview_dto.dart' as _i20;
import 'catalog/dto/mark_viewed_request.dart' as _i21;
import 'catalog/dto/remove_media_from_list_request.dart' as _i22;
import 'catalog/dto/set_media_rating_request.dart' as _i23;
import 'catalog/dto/set_media_visibility_request.dart' as _i24;
import 'catalog/dto/toggle_favorite_request.dart' as _i25;
import 'greeting.dart' as _i26;
import 'recommendation/dto/recommendation_algorithm_option.dart' as _i27;
import 'recommendation/dto/recommendation_card.dart' as _i28;
import 'recommendation/dto/recommendation_config.dart' as _i29;
import 'recommendation/dto/recommendation_feed.dart' as _i30;
import 'recommendation/dto/recommendation_feed_request.dart' as _i31;
import 'recommendation/dto/recommendation_filter_option.dart' as _i32;
import 'recommendation/dto/recommendation_rate_request.dart' as _i33;
import 'recommendation/dto/recommendation_swipe_request.dart' as _i34;
import 'search/media_search_filter_option_dto.dart' as _i35;
import 'search/media_search_filters_dto.dart' as _i36;
import 'search/media_search_item_dto.dart' as _i37;
import 'search/media_search_page_dto.dart' as _i38;
import 'search/media_search_request.dart' as _i39;
import 'shared/app_api_exception.dart' as _i40;
import 'shared/app_bootstrap.dart' as _i41;
import 'shared/create_media_comment_request.dart' as _i42;
import 'shared/create_user_list_request.dart' as _i43;
import 'shared/current_user_profile.dart' as _i44;
import 'shared/delete_user_list_request.dart' as _i45;
import 'shared/home_feed_dto.dart' as _i46;
import 'shared/home_media_card_dto.dart' as _i47;
import 'shared/home_section_dto.dart' as _i48;
import 'shared/media_comment_item_dto.dart' as _i49;
import 'shared/media_comments_page_dto.dart' as _i50;
import 'shared/media_detail_dto.dart' as _i51;
import 'shared/media_external_link_dto.dart' as _i52;
import 'shared/rename_user_list_request.dart' as _i53;
import 'shared/update_media_comment_request.dart' as _i54;
import 'shared/user_settings_dto.dart' as _i55;
import 'user_profile/complete_profile_request.dart' as _i56;
import 'user_profile/dto/profile_activity_stats.dart' as _i57;
import 'user_profile/dto/profile_media_page.dart' as _i58;
import 'user_profile/dto/profile_overview.dart' as _i59;
import 'user_profile/dto/update_user_preferences_request.dart' as _i60;
import 'user_profile/dto/user_preferences.dart' as _i61;
import 'package:view_media_mix_client/src/protocol/catalog/dto/library_bucket_dto.dart'
    as _i62;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _i63;
import 'package:serverpod_admin_client/serverpod_admin_client.dart' as _i64;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _i65;
export 'ai/dto/ai_chat_bootstrap_dto.dart';
export 'ai/dto/ai_chat_request.dart';
export 'ai/dto/ai_chat_response.dart';
export 'ai/dto/ai_chat_result_item_dto.dart';
export 'ai/dto/ai_chat_source_dto.dart';
export 'ai/dto/ai_provider_config_dto.dart';
export 'ai/dto/ai_provider_descriptor.dart';
export 'ai/dto/ai_provider_field_descriptor.dart';
export 'ai/dto/ai_provider_settings_bundle.dart';
export 'ai/dto/ai_similar_media_response_dto.dart';
export 'ai/dto/delete_ai_provider_config_request.dart';
export 'ai/dto/save_ai_chat_result_request.dart';
export 'ai/dto/save_ai_provider_config_request.dart';
export 'ai/dto/test_ai_provider_config_request.dart';
export 'ai/dto/test_ai_provider_config_result_dto.dart';
export 'catalog/dto/add_media_to_list_request.dart';
export 'catalog/dto/library_bucket_dto.dart';
export 'catalog/dto/library_media_page_dto.dart';
export 'catalog/dto/library_overview_dto.dart';
export 'catalog/dto/mark_viewed_request.dart';
export 'catalog/dto/remove_media_from_list_request.dart';
export 'catalog/dto/set_media_rating_request.dart';
export 'catalog/dto/set_media_visibility_request.dart';
export 'catalog/dto/toggle_favorite_request.dart';
export 'greeting.dart';
export 'recommendation/dto/recommendation_algorithm_option.dart';
export 'recommendation/dto/recommendation_card.dart';
export 'recommendation/dto/recommendation_config.dart';
export 'recommendation/dto/recommendation_feed.dart';
export 'recommendation/dto/recommendation_feed_request.dart';
export 'recommendation/dto/recommendation_filter_option.dart';
export 'recommendation/dto/recommendation_rate_request.dart';
export 'recommendation/dto/recommendation_swipe_request.dart';
export 'search/media_search_filter_option_dto.dart';
export 'search/media_search_filters_dto.dart';
export 'search/media_search_item_dto.dart';
export 'search/media_search_page_dto.dart';
export 'search/media_search_request.dart';
export 'shared/app_api_exception.dart';
export 'shared/app_bootstrap.dart';
export 'shared/create_media_comment_request.dart';
export 'shared/create_user_list_request.dart';
export 'shared/current_user_profile.dart';
export 'shared/delete_user_list_request.dart';
export 'shared/home_feed_dto.dart';
export 'shared/home_media_card_dto.dart';
export 'shared/home_section_dto.dart';
export 'shared/media_comment_item_dto.dart';
export 'shared/media_comments_page_dto.dart';
export 'shared/media_detail_dto.dart';
export 'shared/media_external_link_dto.dart';
export 'shared/rename_user_list_request.dart';
export 'shared/update_media_comment_request.dart';
export 'shared/user_settings_dto.dart';
export 'user_profile/complete_profile_request.dart';
export 'user_profile/dto/profile_activity_stats.dart';
export 'user_profile/dto/profile_media_page.dart';
export 'user_profile/dto/profile_overview.dart';
export 'user_profile/dto/update_user_preferences_request.dart';
export 'user_profile/dto/user_preferences.dart';
export 'client.dart';

class Protocol extends _i1.SerializationManager {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  static String? getClassNameFromObjectJson(dynamic data) {
    if (data is! Map) return null;
    final className = data['__className__'] as String?;
    return className;
  }

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;

    final dataClassName = getClassNameFromObjectJson(data);
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on FormatException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _i2.AiChatBootstrapDto) {
      return _i2.AiChatBootstrapDto.fromJson(data) as T;
    }
    if (t == _i3.AiChatRequest) {
      return _i3.AiChatRequest.fromJson(data) as T;
    }
    if (t == _i4.AiChatResponse) {
      return _i4.AiChatResponse.fromJson(data) as T;
    }
    if (t == _i5.AiChatResultItemDto) {
      return _i5.AiChatResultItemDto.fromJson(data) as T;
    }
    if (t == _i6.AiChatSourceDto) {
      return _i6.AiChatSourceDto.fromJson(data) as T;
    }
    if (t == _i7.AiProviderConfigDto) {
      return _i7.AiProviderConfigDto.fromJson(data) as T;
    }
    if (t == _i8.AiProviderDescriptor) {
      return _i8.AiProviderDescriptor.fromJson(data) as T;
    }
    if (t == _i9.AiProviderFieldDescriptor) {
      return _i9.AiProviderFieldDescriptor.fromJson(data) as T;
    }
    if (t == _i10.AiProviderSettingsBundle) {
      return _i10.AiProviderSettingsBundle.fromJson(data) as T;
    }
    if (t == _i11.AiSimilarMediaResponseDto) {
      return _i11.AiSimilarMediaResponseDto.fromJson(data) as T;
    }
    if (t == _i12.DeleteAiProviderConfigRequest) {
      return _i12.DeleteAiProviderConfigRequest.fromJson(data) as T;
    }
    if (t == _i13.SaveAiChatResultRequest) {
      return _i13.SaveAiChatResultRequest.fromJson(data) as T;
    }
    if (t == _i14.SaveAiProviderConfigRequest) {
      return _i14.SaveAiProviderConfigRequest.fromJson(data) as T;
    }
    if (t == _i15.TestAiProviderConfigRequest) {
      return _i15.TestAiProviderConfigRequest.fromJson(data) as T;
    }
    if (t == _i16.TestAiProviderConfigResultDto) {
      return _i16.TestAiProviderConfigResultDto.fromJson(data) as T;
    }
    if (t == _i17.AddMediaToListRequest) {
      return _i17.AddMediaToListRequest.fromJson(data) as T;
    }
    if (t == _i18.LibraryBucketDto) {
      return _i18.LibraryBucketDto.fromJson(data) as T;
    }
    if (t == _i19.LibraryMediaPageDto) {
      return _i19.LibraryMediaPageDto.fromJson(data) as T;
    }
    if (t == _i20.LibraryOverviewDto) {
      return _i20.LibraryOverviewDto.fromJson(data) as T;
    }
    if (t == _i21.MarkViewedRequest) {
      return _i21.MarkViewedRequest.fromJson(data) as T;
    }
    if (t == _i22.RemoveMediaFromListRequest) {
      return _i22.RemoveMediaFromListRequest.fromJson(data) as T;
    }
    if (t == _i23.SetMediaRatingRequest) {
      return _i23.SetMediaRatingRequest.fromJson(data) as T;
    }
    if (t == _i24.SetMediaVisibilityRequest) {
      return _i24.SetMediaVisibilityRequest.fromJson(data) as T;
    }
    if (t == _i25.ToggleFavoriteRequest) {
      return _i25.ToggleFavoriteRequest.fromJson(data) as T;
    }
    if (t == _i26.Greeting) {
      return _i26.Greeting.fromJson(data) as T;
    }
    if (t == _i27.RecommendationAlgorithmOptionDto) {
      return _i27.RecommendationAlgorithmOptionDto.fromJson(data) as T;
    }
    if (t == _i28.RecommendationCardDto) {
      return _i28.RecommendationCardDto.fromJson(data) as T;
    }
    if (t == _i29.RecommendationConfigDto) {
      return _i29.RecommendationConfigDto.fromJson(data) as T;
    }
    if (t == _i30.RecommendationFeedDto) {
      return _i30.RecommendationFeedDto.fromJson(data) as T;
    }
    if (t == _i31.RecommendationFeedRequest) {
      return _i31.RecommendationFeedRequest.fromJson(data) as T;
    }
    if (t == _i32.RecommendationFilterOptionDto) {
      return _i32.RecommendationFilterOptionDto.fromJson(data) as T;
    }
    if (t == _i33.RecommendationRateRequest) {
      return _i33.RecommendationRateRequest.fromJson(data) as T;
    }
    if (t == _i34.RecommendationSwipeRequest) {
      return _i34.RecommendationSwipeRequest.fromJson(data) as T;
    }
    if (t == _i35.MediaSearchFilterOptionDto) {
      return _i35.MediaSearchFilterOptionDto.fromJson(data) as T;
    }
    if (t == _i36.MediaSearchFiltersDto) {
      return _i36.MediaSearchFiltersDto.fromJson(data) as T;
    }
    if (t == _i37.MediaSearchItemDto) {
      return _i37.MediaSearchItemDto.fromJson(data) as T;
    }
    if (t == _i38.MediaSearchPageDto) {
      return _i38.MediaSearchPageDto.fromJson(data) as T;
    }
    if (t == _i39.MediaSearchRequest) {
      return _i39.MediaSearchRequest.fromJson(data) as T;
    }
    if (t == _i40.AppApiException) {
      return _i40.AppApiException.fromJson(data) as T;
    }
    if (t == _i41.AppBootstrap) {
      return _i41.AppBootstrap.fromJson(data) as T;
    }
    if (t == _i42.CreateMediaCommentRequest) {
      return _i42.CreateMediaCommentRequest.fromJson(data) as T;
    }
    if (t == _i43.CreateUserListRequest) {
      return _i43.CreateUserListRequest.fromJson(data) as T;
    }
    if (t == _i44.CurrentUserProfile) {
      return _i44.CurrentUserProfile.fromJson(data) as T;
    }
    if (t == _i45.DeleteUserListRequest) {
      return _i45.DeleteUserListRequest.fromJson(data) as T;
    }
    if (t == _i46.HomeFeedDto) {
      return _i46.HomeFeedDto.fromJson(data) as T;
    }
    if (t == _i47.HomeMediaCardDto) {
      return _i47.HomeMediaCardDto.fromJson(data) as T;
    }
    if (t == _i48.HomeSectionDto) {
      return _i48.HomeSectionDto.fromJson(data) as T;
    }
    if (t == _i49.MediaCommentItemDto) {
      return _i49.MediaCommentItemDto.fromJson(data) as T;
    }
    if (t == _i50.MediaCommentsPageDto) {
      return _i50.MediaCommentsPageDto.fromJson(data) as T;
    }
    if (t == _i51.MediaDetailDto) {
      return _i51.MediaDetailDto.fromJson(data) as T;
    }
    if (t == _i52.MediaExternalLinkDto) {
      return _i52.MediaExternalLinkDto.fromJson(data) as T;
    }
    if (t == _i53.RenameUserListRequest) {
      return _i53.RenameUserListRequest.fromJson(data) as T;
    }
    if (t == _i54.UpdateMediaCommentRequest) {
      return _i54.UpdateMediaCommentRequest.fromJson(data) as T;
    }
    if (t == _i55.UserSettingsDto) {
      return _i55.UserSettingsDto.fromJson(data) as T;
    }
    if (t == _i56.CompleteProfileRequest) {
      return _i56.CompleteProfileRequest.fromJson(data) as T;
    }
    if (t == _i57.ProfileActivityStatsDto) {
      return _i57.ProfileActivityStatsDto.fromJson(data) as T;
    }
    if (t == _i58.ProfileMediaPageDto) {
      return _i58.ProfileMediaPageDto.fromJson(data) as T;
    }
    if (t == _i59.ProfileOverviewDto) {
      return _i59.ProfileOverviewDto.fromJson(data) as T;
    }
    if (t == _i60.UpdateUserPreferencesRequest) {
      return _i60.UpdateUserPreferencesRequest.fromJson(data) as T;
    }
    if (t == _i61.UserPreferencesDto) {
      return _i61.UserPreferencesDto.fromJson(data) as T;
    }
    if (t == _i1.getType<_i2.AiChatBootstrapDto?>()) {
      return (data != null ? _i2.AiChatBootstrapDto.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i3.AiChatRequest?>()) {
      return (data != null ? _i3.AiChatRequest.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i4.AiChatResponse?>()) {
      return (data != null ? _i4.AiChatResponse.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i5.AiChatResultItemDto?>()) {
      return (data != null ? _i5.AiChatResultItemDto.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i6.AiChatSourceDto?>()) {
      return (data != null ? _i6.AiChatSourceDto.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i7.AiProviderConfigDto?>()) {
      return (data != null ? _i7.AiProviderConfigDto.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i8.AiProviderDescriptor?>()) {
      return (data != null ? _i8.AiProviderDescriptor.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i9.AiProviderFieldDescriptor?>()) {
      return (data != null
              ? _i9.AiProviderFieldDescriptor.fromJson(data)
              : null)
          as T;
    }
    if (t == _i1.getType<_i10.AiProviderSettingsBundle?>()) {
      return (data != null
              ? _i10.AiProviderSettingsBundle.fromJson(data)
              : null)
          as T;
    }
    if (t == _i1.getType<_i11.AiSimilarMediaResponseDto?>()) {
      return (data != null
              ? _i11.AiSimilarMediaResponseDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _i1.getType<_i12.DeleteAiProviderConfigRequest?>()) {
      return (data != null
              ? _i12.DeleteAiProviderConfigRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _i1.getType<_i13.SaveAiChatResultRequest?>()) {
      return (data != null ? _i13.SaveAiChatResultRequest.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i14.SaveAiProviderConfigRequest?>()) {
      return (data != null
              ? _i14.SaveAiProviderConfigRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _i1.getType<_i15.TestAiProviderConfigRequest?>()) {
      return (data != null
              ? _i15.TestAiProviderConfigRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _i1.getType<_i16.TestAiProviderConfigResultDto?>()) {
      return (data != null
              ? _i16.TestAiProviderConfigResultDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _i1.getType<_i17.AddMediaToListRequest?>()) {
      return (data != null ? _i17.AddMediaToListRequest.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i18.LibraryBucketDto?>()) {
      return (data != null ? _i18.LibraryBucketDto.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i19.LibraryMediaPageDto?>()) {
      return (data != null ? _i19.LibraryMediaPageDto.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i20.LibraryOverviewDto?>()) {
      return (data != null ? _i20.LibraryOverviewDto.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i21.MarkViewedRequest?>()) {
      return (data != null ? _i21.MarkViewedRequest.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i22.RemoveMediaFromListRequest?>()) {
      return (data != null
              ? _i22.RemoveMediaFromListRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _i1.getType<_i23.SetMediaRatingRequest?>()) {
      return (data != null ? _i23.SetMediaRatingRequest.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i24.SetMediaVisibilityRequest?>()) {
      return (data != null
              ? _i24.SetMediaVisibilityRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _i1.getType<_i25.ToggleFavoriteRequest?>()) {
      return (data != null ? _i25.ToggleFavoriteRequest.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i26.Greeting?>()) {
      return (data != null ? _i26.Greeting.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i27.RecommendationAlgorithmOptionDto?>()) {
      return (data != null
              ? _i27.RecommendationAlgorithmOptionDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _i1.getType<_i28.RecommendationCardDto?>()) {
      return (data != null ? _i28.RecommendationCardDto.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i29.RecommendationConfigDto?>()) {
      return (data != null ? _i29.RecommendationConfigDto.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i30.RecommendationFeedDto?>()) {
      return (data != null ? _i30.RecommendationFeedDto.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i31.RecommendationFeedRequest?>()) {
      return (data != null
              ? _i31.RecommendationFeedRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _i1.getType<_i32.RecommendationFilterOptionDto?>()) {
      return (data != null
              ? _i32.RecommendationFilterOptionDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _i1.getType<_i33.RecommendationRateRequest?>()) {
      return (data != null
              ? _i33.RecommendationRateRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _i1.getType<_i34.RecommendationSwipeRequest?>()) {
      return (data != null
              ? _i34.RecommendationSwipeRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _i1.getType<_i35.MediaSearchFilterOptionDto?>()) {
      return (data != null
              ? _i35.MediaSearchFilterOptionDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _i1.getType<_i36.MediaSearchFiltersDto?>()) {
      return (data != null ? _i36.MediaSearchFiltersDto.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i37.MediaSearchItemDto?>()) {
      return (data != null ? _i37.MediaSearchItemDto.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i38.MediaSearchPageDto?>()) {
      return (data != null ? _i38.MediaSearchPageDto.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i39.MediaSearchRequest?>()) {
      return (data != null ? _i39.MediaSearchRequest.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i40.AppApiException?>()) {
      return (data != null ? _i40.AppApiException.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i41.AppBootstrap?>()) {
      return (data != null ? _i41.AppBootstrap.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i42.CreateMediaCommentRequest?>()) {
      return (data != null
              ? _i42.CreateMediaCommentRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _i1.getType<_i43.CreateUserListRequest?>()) {
      return (data != null ? _i43.CreateUserListRequest.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i44.CurrentUserProfile?>()) {
      return (data != null ? _i44.CurrentUserProfile.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i45.DeleteUserListRequest?>()) {
      return (data != null ? _i45.DeleteUserListRequest.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i46.HomeFeedDto?>()) {
      return (data != null ? _i46.HomeFeedDto.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i47.HomeMediaCardDto?>()) {
      return (data != null ? _i47.HomeMediaCardDto.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i48.HomeSectionDto?>()) {
      return (data != null ? _i48.HomeSectionDto.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i49.MediaCommentItemDto?>()) {
      return (data != null ? _i49.MediaCommentItemDto.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i50.MediaCommentsPageDto?>()) {
      return (data != null ? _i50.MediaCommentsPageDto.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i51.MediaDetailDto?>()) {
      return (data != null ? _i51.MediaDetailDto.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i52.MediaExternalLinkDto?>()) {
      return (data != null ? _i52.MediaExternalLinkDto.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i53.RenameUserListRequest?>()) {
      return (data != null ? _i53.RenameUserListRequest.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i54.UpdateMediaCommentRequest?>()) {
      return (data != null
              ? _i54.UpdateMediaCommentRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _i1.getType<_i55.UserSettingsDto?>()) {
      return (data != null ? _i55.UserSettingsDto.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i56.CompleteProfileRequest?>()) {
      return (data != null ? _i56.CompleteProfileRequest.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i57.ProfileActivityStatsDto?>()) {
      return (data != null ? _i57.ProfileActivityStatsDto.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i58.ProfileMediaPageDto?>()) {
      return (data != null ? _i58.ProfileMediaPageDto.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i59.ProfileOverviewDto?>()) {
      return (data != null ? _i59.ProfileOverviewDto.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i60.UpdateUserPreferencesRequest?>()) {
      return (data != null
              ? _i60.UpdateUserPreferencesRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _i1.getType<_i61.UserPreferencesDto?>()) {
      return (data != null ? _i61.UserPreferencesDto.fromJson(data) : null)
          as T;
    }
    if (t == List<_i6.AiChatSourceDto>) {
      return (data as List)
              .map((e) => deserialize<_i6.AiChatSourceDto>(e))
              .toList()
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_i5.AiChatResultItemDto>) {
      return (data as List)
              .map((e) => deserialize<_i5.AiChatResultItemDto>(e))
              .toList()
          as T;
    }
    if (t == List<_i9.AiProviderFieldDescriptor>) {
      return (data as List)
              .map((e) => deserialize<_i9.AiProviderFieldDescriptor>(e))
              .toList()
          as T;
    }
    if (t == List<_i8.AiProviderDescriptor>) {
      return (data as List)
              .map((e) => deserialize<_i8.AiProviderDescriptor>(e))
              .toList()
          as T;
    }
    if (t == List<_i7.AiProviderConfigDto>) {
      return (data as List)
              .map((e) => deserialize<_i7.AiProviderConfigDto>(e))
              .toList()
          as T;
    }
    if (t == List<_i47.HomeMediaCardDto>) {
      return (data as List)
              .map((e) => deserialize<_i47.HomeMediaCardDto>(e))
              .toList()
          as T;
    }
    if (t == Map<String, String>) {
      return (data as Map).map(
            (k, v) => MapEntry(deserialize<String>(k), deserialize<String>(v)),
          )
          as T;
    }
    if (t == List<_i18.LibraryBucketDto>) {
      return (data as List)
              .map((e) => deserialize<_i18.LibraryBucketDto>(e))
              .toList()
          as T;
    }
    if (t == List<_i27.RecommendationAlgorithmOptionDto>) {
      return (data as List)
              .map((e) => deserialize<_i27.RecommendationAlgorithmOptionDto>(e))
              .toList()
          as T;
    }
    if (t == List<_i32.RecommendationFilterOptionDto>) {
      return (data as List)
              .map((e) => deserialize<_i32.RecommendationFilterOptionDto>(e))
              .toList()
          as T;
    }
    if (t == List<_i28.RecommendationCardDto>) {
      return (data as List)
              .map((e) => deserialize<_i28.RecommendationCardDto>(e))
              .toList()
          as T;
    }
    if (t == List<_i35.MediaSearchFilterOptionDto>) {
      return (data as List)
              .map((e) => deserialize<_i35.MediaSearchFilterOptionDto>(e))
              .toList()
          as T;
    }
    if (t == List<_i37.MediaSearchItemDto>) {
      return (data as List)
              .map((e) => deserialize<_i37.MediaSearchItemDto>(e))
              .toList()
          as T;
    }
    if (t == List<_i48.HomeSectionDto>) {
      return (data as List)
              .map((e) => deserialize<_i48.HomeSectionDto>(e))
              .toList()
          as T;
    }
    if (t == List<_i49.MediaCommentItemDto>) {
      return (data as List)
              .map((e) => deserialize<_i49.MediaCommentItemDto>(e))
              .toList()
          as T;
    }
    if (t == List<_i52.MediaExternalLinkDto>) {
      return (data as List)
              .map((e) => deserialize<_i52.MediaExternalLinkDto>(e))
              .toList()
          as T;
    }
    if (t == List<_i62.LibraryBucketDto>) {
      return (data as List)
              .map((e) => deserialize<_i62.LibraryBucketDto>(e))
              .toList()
          as T;
    }
    try {
      return _i63.Protocol().deserialize<T>(data, t);
    } on _i1.DeserializationTypeNotFoundException catch (_) {}
    try {
      return _i64.Protocol().deserialize<T>(data, t);
    } on _i1.DeserializationTypeNotFoundException catch (_) {}
    try {
      return _i65.Protocol().deserialize<T>(data, t);
    } on _i1.DeserializationTypeNotFoundException catch (_) {}
    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _i2.AiChatBootstrapDto => 'AiChatBootstrapDto',
      _i3.AiChatRequest => 'AiChatRequest',
      _i4.AiChatResponse => 'AiChatResponse',
      _i5.AiChatResultItemDto => 'AiChatResultItemDto',
      _i6.AiChatSourceDto => 'AiChatSourceDto',
      _i7.AiProviderConfigDto => 'AiProviderConfigDto',
      _i8.AiProviderDescriptor => 'AiProviderDescriptor',
      _i9.AiProviderFieldDescriptor => 'AiProviderFieldDescriptor',
      _i10.AiProviderSettingsBundle => 'AiProviderSettingsBundle',
      _i11.AiSimilarMediaResponseDto => 'AiSimilarMediaResponseDto',
      _i12.DeleteAiProviderConfigRequest => 'DeleteAiProviderConfigRequest',
      _i13.SaveAiChatResultRequest => 'SaveAiChatResultRequest',
      _i14.SaveAiProviderConfigRequest => 'SaveAiProviderConfigRequest',
      _i15.TestAiProviderConfigRequest => 'TestAiProviderConfigRequest',
      _i16.TestAiProviderConfigResultDto => 'TestAiProviderConfigResultDto',
      _i17.AddMediaToListRequest => 'AddMediaToListRequest',
      _i18.LibraryBucketDto => 'LibraryBucketDto',
      _i19.LibraryMediaPageDto => 'LibraryMediaPageDto',
      _i20.LibraryOverviewDto => 'LibraryOverviewDto',
      _i21.MarkViewedRequest => 'MarkViewedRequest',
      _i22.RemoveMediaFromListRequest => 'RemoveMediaFromListRequest',
      _i23.SetMediaRatingRequest => 'SetMediaRatingRequest',
      _i24.SetMediaVisibilityRequest => 'SetMediaVisibilityRequest',
      _i25.ToggleFavoriteRequest => 'ToggleFavoriteRequest',
      _i26.Greeting => 'Greeting',
      _i27.RecommendationAlgorithmOptionDto =>
        'RecommendationAlgorithmOptionDto',
      _i28.RecommendationCardDto => 'RecommendationCardDto',
      _i29.RecommendationConfigDto => 'RecommendationConfigDto',
      _i30.RecommendationFeedDto => 'RecommendationFeedDto',
      _i31.RecommendationFeedRequest => 'RecommendationFeedRequest',
      _i32.RecommendationFilterOptionDto => 'RecommendationFilterOptionDto',
      _i33.RecommendationRateRequest => 'RecommendationRateRequest',
      _i34.RecommendationSwipeRequest => 'RecommendationSwipeRequest',
      _i35.MediaSearchFilterOptionDto => 'MediaSearchFilterOptionDto',
      _i36.MediaSearchFiltersDto => 'MediaSearchFiltersDto',
      _i37.MediaSearchItemDto => 'MediaSearchItemDto',
      _i38.MediaSearchPageDto => 'MediaSearchPageDto',
      _i39.MediaSearchRequest => 'MediaSearchRequest',
      _i40.AppApiException => 'AppApiException',
      _i41.AppBootstrap => 'AppBootstrap',
      _i42.CreateMediaCommentRequest => 'CreateMediaCommentRequest',
      _i43.CreateUserListRequest => 'CreateUserListRequest',
      _i44.CurrentUserProfile => 'CurrentUserProfile',
      _i45.DeleteUserListRequest => 'DeleteUserListRequest',
      _i46.HomeFeedDto => 'HomeFeedDto',
      _i47.HomeMediaCardDto => 'HomeMediaCardDto',
      _i48.HomeSectionDto => 'HomeSectionDto',
      _i49.MediaCommentItemDto => 'MediaCommentItemDto',
      _i50.MediaCommentsPageDto => 'MediaCommentsPageDto',
      _i51.MediaDetailDto => 'MediaDetailDto',
      _i52.MediaExternalLinkDto => 'MediaExternalLinkDto',
      _i53.RenameUserListRequest => 'RenameUserListRequest',
      _i54.UpdateMediaCommentRequest => 'UpdateMediaCommentRequest',
      _i55.UserSettingsDto => 'UserSettingsDto',
      _i56.CompleteProfileRequest => 'CompleteProfileRequest',
      _i57.ProfileActivityStatsDto => 'ProfileActivityStatsDto',
      _i58.ProfileMediaPageDto => 'ProfileMediaPageDto',
      _i59.ProfileOverviewDto => 'ProfileOverviewDto',
      _i60.UpdateUserPreferencesRequest => 'UpdateUserPreferencesRequest',
      _i61.UserPreferencesDto => 'UserPreferencesDto',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst(
        'view_media_mix.',
        '',
      );
    }

    switch (data) {
      case _i2.AiChatBootstrapDto():
        return 'AiChatBootstrapDto';
      case _i3.AiChatRequest():
        return 'AiChatRequest';
      case _i4.AiChatResponse():
        return 'AiChatResponse';
      case _i5.AiChatResultItemDto():
        return 'AiChatResultItemDto';
      case _i6.AiChatSourceDto():
        return 'AiChatSourceDto';
      case _i7.AiProviderConfigDto():
        return 'AiProviderConfigDto';
      case _i8.AiProviderDescriptor():
        return 'AiProviderDescriptor';
      case _i9.AiProviderFieldDescriptor():
        return 'AiProviderFieldDescriptor';
      case _i10.AiProviderSettingsBundle():
        return 'AiProviderSettingsBundle';
      case _i11.AiSimilarMediaResponseDto():
        return 'AiSimilarMediaResponseDto';
      case _i12.DeleteAiProviderConfigRequest():
        return 'DeleteAiProviderConfigRequest';
      case _i13.SaveAiChatResultRequest():
        return 'SaveAiChatResultRequest';
      case _i14.SaveAiProviderConfigRequest():
        return 'SaveAiProviderConfigRequest';
      case _i15.TestAiProviderConfigRequest():
        return 'TestAiProviderConfigRequest';
      case _i16.TestAiProviderConfigResultDto():
        return 'TestAiProviderConfigResultDto';
      case _i17.AddMediaToListRequest():
        return 'AddMediaToListRequest';
      case _i18.LibraryBucketDto():
        return 'LibraryBucketDto';
      case _i19.LibraryMediaPageDto():
        return 'LibraryMediaPageDto';
      case _i20.LibraryOverviewDto():
        return 'LibraryOverviewDto';
      case _i21.MarkViewedRequest():
        return 'MarkViewedRequest';
      case _i22.RemoveMediaFromListRequest():
        return 'RemoveMediaFromListRequest';
      case _i23.SetMediaRatingRequest():
        return 'SetMediaRatingRequest';
      case _i24.SetMediaVisibilityRequest():
        return 'SetMediaVisibilityRequest';
      case _i25.ToggleFavoriteRequest():
        return 'ToggleFavoriteRequest';
      case _i26.Greeting():
        return 'Greeting';
      case _i27.RecommendationAlgorithmOptionDto():
        return 'RecommendationAlgorithmOptionDto';
      case _i28.RecommendationCardDto():
        return 'RecommendationCardDto';
      case _i29.RecommendationConfigDto():
        return 'RecommendationConfigDto';
      case _i30.RecommendationFeedDto():
        return 'RecommendationFeedDto';
      case _i31.RecommendationFeedRequest():
        return 'RecommendationFeedRequest';
      case _i32.RecommendationFilterOptionDto():
        return 'RecommendationFilterOptionDto';
      case _i33.RecommendationRateRequest():
        return 'RecommendationRateRequest';
      case _i34.RecommendationSwipeRequest():
        return 'RecommendationSwipeRequest';
      case _i35.MediaSearchFilterOptionDto():
        return 'MediaSearchFilterOptionDto';
      case _i36.MediaSearchFiltersDto():
        return 'MediaSearchFiltersDto';
      case _i37.MediaSearchItemDto():
        return 'MediaSearchItemDto';
      case _i38.MediaSearchPageDto():
        return 'MediaSearchPageDto';
      case _i39.MediaSearchRequest():
        return 'MediaSearchRequest';
      case _i40.AppApiException():
        return 'AppApiException';
      case _i41.AppBootstrap():
        return 'AppBootstrap';
      case _i42.CreateMediaCommentRequest():
        return 'CreateMediaCommentRequest';
      case _i43.CreateUserListRequest():
        return 'CreateUserListRequest';
      case _i44.CurrentUserProfile():
        return 'CurrentUserProfile';
      case _i45.DeleteUserListRequest():
        return 'DeleteUserListRequest';
      case _i46.HomeFeedDto():
        return 'HomeFeedDto';
      case _i47.HomeMediaCardDto():
        return 'HomeMediaCardDto';
      case _i48.HomeSectionDto():
        return 'HomeSectionDto';
      case _i49.MediaCommentItemDto():
        return 'MediaCommentItemDto';
      case _i50.MediaCommentsPageDto():
        return 'MediaCommentsPageDto';
      case _i51.MediaDetailDto():
        return 'MediaDetailDto';
      case _i52.MediaExternalLinkDto():
        return 'MediaExternalLinkDto';
      case _i53.RenameUserListRequest():
        return 'RenameUserListRequest';
      case _i54.UpdateMediaCommentRequest():
        return 'UpdateMediaCommentRequest';
      case _i55.UserSettingsDto():
        return 'UserSettingsDto';
      case _i56.CompleteProfileRequest():
        return 'CompleteProfileRequest';
      case _i57.ProfileActivityStatsDto():
        return 'ProfileActivityStatsDto';
      case _i58.ProfileMediaPageDto():
        return 'ProfileMediaPageDto';
      case _i59.ProfileOverviewDto():
        return 'ProfileOverviewDto';
      case _i60.UpdateUserPreferencesRequest():
        return 'UpdateUserPreferencesRequest';
      case _i61.UserPreferencesDto():
        return 'UserPreferencesDto';
    }
    className = _i63.Protocol().getClassNameForObject(data);
    if (className != null) {
      return 'serverpod_auth_idp.$className';
    }
    className = _i64.Protocol().getClassNameForObject(data);
    if (className != null) {
      return 'serverpod_admin.$className';
    }
    className = _i65.Protocol().getClassNameForObject(data);
    if (className != null) {
      return 'serverpod_auth_core.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'AiChatBootstrapDto') {
      return deserialize<_i2.AiChatBootstrapDto>(data['data']);
    }
    if (dataClassName == 'AiChatRequest') {
      return deserialize<_i3.AiChatRequest>(data['data']);
    }
    if (dataClassName == 'AiChatResponse') {
      return deserialize<_i4.AiChatResponse>(data['data']);
    }
    if (dataClassName == 'AiChatResultItemDto') {
      return deserialize<_i5.AiChatResultItemDto>(data['data']);
    }
    if (dataClassName == 'AiChatSourceDto') {
      return deserialize<_i6.AiChatSourceDto>(data['data']);
    }
    if (dataClassName == 'AiProviderConfigDto') {
      return deserialize<_i7.AiProviderConfigDto>(data['data']);
    }
    if (dataClassName == 'AiProviderDescriptor') {
      return deserialize<_i8.AiProviderDescriptor>(data['data']);
    }
    if (dataClassName == 'AiProviderFieldDescriptor') {
      return deserialize<_i9.AiProviderFieldDescriptor>(data['data']);
    }
    if (dataClassName == 'AiProviderSettingsBundle') {
      return deserialize<_i10.AiProviderSettingsBundle>(data['data']);
    }
    if (dataClassName == 'AiSimilarMediaResponseDto') {
      return deserialize<_i11.AiSimilarMediaResponseDto>(data['data']);
    }
    if (dataClassName == 'DeleteAiProviderConfigRequest') {
      return deserialize<_i12.DeleteAiProviderConfigRequest>(data['data']);
    }
    if (dataClassName == 'SaveAiChatResultRequest') {
      return deserialize<_i13.SaveAiChatResultRequest>(data['data']);
    }
    if (dataClassName == 'SaveAiProviderConfigRequest') {
      return deserialize<_i14.SaveAiProviderConfigRequest>(data['data']);
    }
    if (dataClassName == 'TestAiProviderConfigRequest') {
      return deserialize<_i15.TestAiProviderConfigRequest>(data['data']);
    }
    if (dataClassName == 'TestAiProviderConfigResultDto') {
      return deserialize<_i16.TestAiProviderConfigResultDto>(data['data']);
    }
    if (dataClassName == 'AddMediaToListRequest') {
      return deserialize<_i17.AddMediaToListRequest>(data['data']);
    }
    if (dataClassName == 'LibraryBucketDto') {
      return deserialize<_i18.LibraryBucketDto>(data['data']);
    }
    if (dataClassName == 'LibraryMediaPageDto') {
      return deserialize<_i19.LibraryMediaPageDto>(data['data']);
    }
    if (dataClassName == 'LibraryOverviewDto') {
      return deserialize<_i20.LibraryOverviewDto>(data['data']);
    }
    if (dataClassName == 'MarkViewedRequest') {
      return deserialize<_i21.MarkViewedRequest>(data['data']);
    }
    if (dataClassName == 'RemoveMediaFromListRequest') {
      return deserialize<_i22.RemoveMediaFromListRequest>(data['data']);
    }
    if (dataClassName == 'SetMediaRatingRequest') {
      return deserialize<_i23.SetMediaRatingRequest>(data['data']);
    }
    if (dataClassName == 'SetMediaVisibilityRequest') {
      return deserialize<_i24.SetMediaVisibilityRequest>(data['data']);
    }
    if (dataClassName == 'ToggleFavoriteRequest') {
      return deserialize<_i25.ToggleFavoriteRequest>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_i26.Greeting>(data['data']);
    }
    if (dataClassName == 'RecommendationAlgorithmOptionDto') {
      return deserialize<_i27.RecommendationAlgorithmOptionDto>(data['data']);
    }
    if (dataClassName == 'RecommendationCardDto') {
      return deserialize<_i28.RecommendationCardDto>(data['data']);
    }
    if (dataClassName == 'RecommendationConfigDto') {
      return deserialize<_i29.RecommendationConfigDto>(data['data']);
    }
    if (dataClassName == 'RecommendationFeedDto') {
      return deserialize<_i30.RecommendationFeedDto>(data['data']);
    }
    if (dataClassName == 'RecommendationFeedRequest') {
      return deserialize<_i31.RecommendationFeedRequest>(data['data']);
    }
    if (dataClassName == 'RecommendationFilterOptionDto') {
      return deserialize<_i32.RecommendationFilterOptionDto>(data['data']);
    }
    if (dataClassName == 'RecommendationRateRequest') {
      return deserialize<_i33.RecommendationRateRequest>(data['data']);
    }
    if (dataClassName == 'RecommendationSwipeRequest') {
      return deserialize<_i34.RecommendationSwipeRequest>(data['data']);
    }
    if (dataClassName == 'MediaSearchFilterOptionDto') {
      return deserialize<_i35.MediaSearchFilterOptionDto>(data['data']);
    }
    if (dataClassName == 'MediaSearchFiltersDto') {
      return deserialize<_i36.MediaSearchFiltersDto>(data['data']);
    }
    if (dataClassName == 'MediaSearchItemDto') {
      return deserialize<_i37.MediaSearchItemDto>(data['data']);
    }
    if (dataClassName == 'MediaSearchPageDto') {
      return deserialize<_i38.MediaSearchPageDto>(data['data']);
    }
    if (dataClassName == 'MediaSearchRequest') {
      return deserialize<_i39.MediaSearchRequest>(data['data']);
    }
    if (dataClassName == 'AppApiException') {
      return deserialize<_i40.AppApiException>(data['data']);
    }
    if (dataClassName == 'AppBootstrap') {
      return deserialize<_i41.AppBootstrap>(data['data']);
    }
    if (dataClassName == 'CreateMediaCommentRequest') {
      return deserialize<_i42.CreateMediaCommentRequest>(data['data']);
    }
    if (dataClassName == 'CreateUserListRequest') {
      return deserialize<_i43.CreateUserListRequest>(data['data']);
    }
    if (dataClassName == 'CurrentUserProfile') {
      return deserialize<_i44.CurrentUserProfile>(data['data']);
    }
    if (dataClassName == 'DeleteUserListRequest') {
      return deserialize<_i45.DeleteUserListRequest>(data['data']);
    }
    if (dataClassName == 'HomeFeedDto') {
      return deserialize<_i46.HomeFeedDto>(data['data']);
    }
    if (dataClassName == 'HomeMediaCardDto') {
      return deserialize<_i47.HomeMediaCardDto>(data['data']);
    }
    if (dataClassName == 'HomeSectionDto') {
      return deserialize<_i48.HomeSectionDto>(data['data']);
    }
    if (dataClassName == 'MediaCommentItemDto') {
      return deserialize<_i49.MediaCommentItemDto>(data['data']);
    }
    if (dataClassName == 'MediaCommentsPageDto') {
      return deserialize<_i50.MediaCommentsPageDto>(data['data']);
    }
    if (dataClassName == 'MediaDetailDto') {
      return deserialize<_i51.MediaDetailDto>(data['data']);
    }
    if (dataClassName == 'MediaExternalLinkDto') {
      return deserialize<_i52.MediaExternalLinkDto>(data['data']);
    }
    if (dataClassName == 'RenameUserListRequest') {
      return deserialize<_i53.RenameUserListRequest>(data['data']);
    }
    if (dataClassName == 'UpdateMediaCommentRequest') {
      return deserialize<_i54.UpdateMediaCommentRequest>(data['data']);
    }
    if (dataClassName == 'UserSettingsDto') {
      return deserialize<_i55.UserSettingsDto>(data['data']);
    }
    if (dataClassName == 'CompleteProfileRequest') {
      return deserialize<_i56.CompleteProfileRequest>(data['data']);
    }
    if (dataClassName == 'ProfileActivityStatsDto') {
      return deserialize<_i57.ProfileActivityStatsDto>(data['data']);
    }
    if (dataClassName == 'ProfileMediaPageDto') {
      return deserialize<_i58.ProfileMediaPageDto>(data['data']);
    }
    if (dataClassName == 'ProfileOverviewDto') {
      return deserialize<_i59.ProfileOverviewDto>(data['data']);
    }
    if (dataClassName == 'UpdateUserPreferencesRequest') {
      return deserialize<_i60.UpdateUserPreferencesRequest>(data['data']);
    }
    if (dataClassName == 'UserPreferencesDto') {
      return deserialize<_i61.UserPreferencesDto>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      data['className'] = dataClassName.substring(19);
      return _i63.Protocol().deserializeByClassName(data);
    }
    if (dataClassName.startsWith('serverpod_admin.')) {
      data['className'] = dataClassName.substring(16);
      return _i64.Protocol().deserializeByClassName(data);
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      data['className'] = dataClassName.substring(20);
      return _i65.Protocol().deserializeByClassName(data);
    }
    return super.deserializeByClassName(data);
  }
}
