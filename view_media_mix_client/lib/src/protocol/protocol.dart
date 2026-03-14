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
import 'catalog/dto/add_media_to_list_request.dart' as _i2;
import 'catalog/dto/library_bucket_dto.dart' as _i3;
import 'catalog/dto/library_media_page_dto.dart' as _i4;
import 'catalog/dto/library_overview_dto.dart' as _i5;
import 'catalog/dto/mark_viewed_request.dart' as _i6;
import 'catalog/dto/remove_media_from_list_request.dart' as _i7;
import 'catalog/dto/set_media_rating_request.dart' as _i8;
import 'catalog/dto/set_media_visibility_request.dart' as _i9;
import 'catalog/dto/toggle_favorite_request.dart' as _i10;
import 'greeting.dart' as _i11;
import 'recommendation/dto/recommendation_algorithm_option.dart' as _i12;
import 'recommendation/dto/recommendation_card.dart' as _i13;
import 'recommendation/dto/recommendation_config.dart' as _i14;
import 'recommendation/dto/recommendation_feed.dart' as _i15;
import 'recommendation/dto/recommendation_feed_request.dart' as _i16;
import 'recommendation/dto/recommendation_filter_option.dart' as _i17;
import 'recommendation/dto/recommendation_rate_request.dart' as _i18;
import 'recommendation/dto/recommendation_swipe_request.dart' as _i19;
import 'search/media_search_filter_option_dto.dart' as _i20;
import 'search/media_search_filters_dto.dart' as _i21;
import 'search/media_search_item_dto.dart' as _i22;
import 'search/media_search_page_dto.dart' as _i23;
import 'search/media_search_request.dart' as _i24;
import 'shared/app_api_exception.dart' as _i25;
import 'shared/app_bootstrap.dart' as _i26;
import 'shared/create_media_comment_request.dart' as _i27;
import 'shared/create_user_list_request.dart' as _i28;
import 'shared/current_user_profile.dart' as _i29;
import 'shared/delete_user_list_request.dart' as _i30;
import 'shared/home_feed_dto.dart' as _i31;
import 'shared/home_media_card_dto.dart' as _i32;
import 'shared/home_section_dto.dart' as _i33;
import 'shared/media_comment_item_dto.dart' as _i34;
import 'shared/media_comments_page_dto.dart' as _i35;
import 'shared/media_detail_dto.dart' as _i36;
import 'shared/media_external_link_dto.dart' as _i37;
import 'shared/rename_user_list_request.dart' as _i38;
import 'shared/update_media_comment_request.dart' as _i39;
import 'shared/user_settings_dto.dart' as _i40;
import 'user_profile/complete_profile_request.dart' as _i41;
import 'user_profile/dto/profile_activity_stats.dart' as _i42;
import 'user_profile/dto/profile_media_page.dart' as _i43;
import 'user_profile/dto/profile_overview.dart' as _i44;
import 'user_profile/dto/update_user_preferences_request.dart' as _i45;
import 'user_profile/dto/user_preferences.dart' as _i46;
import 'package:view_media_mix_client/src/protocol/catalog/dto/library_bucket_dto.dart'
    as _i47;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _i48;
import 'package:serverpod_admin_client/serverpod_admin_client.dart' as _i49;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _i50;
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

    if (t == _i2.AddMediaToListRequest) {
      return _i2.AddMediaToListRequest.fromJson(data) as T;
    }
    if (t == _i3.LibraryBucketDto) {
      return _i3.LibraryBucketDto.fromJson(data) as T;
    }
    if (t == _i4.LibraryMediaPageDto) {
      return _i4.LibraryMediaPageDto.fromJson(data) as T;
    }
    if (t == _i5.LibraryOverviewDto) {
      return _i5.LibraryOverviewDto.fromJson(data) as T;
    }
    if (t == _i6.MarkViewedRequest) {
      return _i6.MarkViewedRequest.fromJson(data) as T;
    }
    if (t == _i7.RemoveMediaFromListRequest) {
      return _i7.RemoveMediaFromListRequest.fromJson(data) as T;
    }
    if (t == _i8.SetMediaRatingRequest) {
      return _i8.SetMediaRatingRequest.fromJson(data) as T;
    }
    if (t == _i9.SetMediaVisibilityRequest) {
      return _i9.SetMediaVisibilityRequest.fromJson(data) as T;
    }
    if (t == _i10.ToggleFavoriteRequest) {
      return _i10.ToggleFavoriteRequest.fromJson(data) as T;
    }
    if (t == _i11.Greeting) {
      return _i11.Greeting.fromJson(data) as T;
    }
    if (t == _i12.RecommendationAlgorithmOptionDto) {
      return _i12.RecommendationAlgorithmOptionDto.fromJson(data) as T;
    }
    if (t == _i13.RecommendationCardDto) {
      return _i13.RecommendationCardDto.fromJson(data) as T;
    }
    if (t == _i14.RecommendationConfigDto) {
      return _i14.RecommendationConfigDto.fromJson(data) as T;
    }
    if (t == _i15.RecommendationFeedDto) {
      return _i15.RecommendationFeedDto.fromJson(data) as T;
    }
    if (t == _i16.RecommendationFeedRequest) {
      return _i16.RecommendationFeedRequest.fromJson(data) as T;
    }
    if (t == _i17.RecommendationFilterOptionDto) {
      return _i17.RecommendationFilterOptionDto.fromJson(data) as T;
    }
    if (t == _i18.RecommendationRateRequest) {
      return _i18.RecommendationRateRequest.fromJson(data) as T;
    }
    if (t == _i19.RecommendationSwipeRequest) {
      return _i19.RecommendationSwipeRequest.fromJson(data) as T;
    }
    if (t == _i20.MediaSearchFilterOptionDto) {
      return _i20.MediaSearchFilterOptionDto.fromJson(data) as T;
    }
    if (t == _i21.MediaSearchFiltersDto) {
      return _i21.MediaSearchFiltersDto.fromJson(data) as T;
    }
    if (t == _i22.MediaSearchItemDto) {
      return _i22.MediaSearchItemDto.fromJson(data) as T;
    }
    if (t == _i23.MediaSearchPageDto) {
      return _i23.MediaSearchPageDto.fromJson(data) as T;
    }
    if (t == _i24.MediaSearchRequest) {
      return _i24.MediaSearchRequest.fromJson(data) as T;
    }
    if (t == _i25.AppApiException) {
      return _i25.AppApiException.fromJson(data) as T;
    }
    if (t == _i26.AppBootstrap) {
      return _i26.AppBootstrap.fromJson(data) as T;
    }
    if (t == _i27.CreateMediaCommentRequest) {
      return _i27.CreateMediaCommentRequest.fromJson(data) as T;
    }
    if (t == _i28.CreateUserListRequest) {
      return _i28.CreateUserListRequest.fromJson(data) as T;
    }
    if (t == _i29.CurrentUserProfile) {
      return _i29.CurrentUserProfile.fromJson(data) as T;
    }
    if (t == _i30.DeleteUserListRequest) {
      return _i30.DeleteUserListRequest.fromJson(data) as T;
    }
    if (t == _i31.HomeFeedDto) {
      return _i31.HomeFeedDto.fromJson(data) as T;
    }
    if (t == _i32.HomeMediaCardDto) {
      return _i32.HomeMediaCardDto.fromJson(data) as T;
    }
    if (t == _i33.HomeSectionDto) {
      return _i33.HomeSectionDto.fromJson(data) as T;
    }
    if (t == _i34.MediaCommentItemDto) {
      return _i34.MediaCommentItemDto.fromJson(data) as T;
    }
    if (t == _i35.MediaCommentsPageDto) {
      return _i35.MediaCommentsPageDto.fromJson(data) as T;
    }
    if (t == _i36.MediaDetailDto) {
      return _i36.MediaDetailDto.fromJson(data) as T;
    }
    if (t == _i37.MediaExternalLinkDto) {
      return _i37.MediaExternalLinkDto.fromJson(data) as T;
    }
    if (t == _i38.RenameUserListRequest) {
      return _i38.RenameUserListRequest.fromJson(data) as T;
    }
    if (t == _i39.UpdateMediaCommentRequest) {
      return _i39.UpdateMediaCommentRequest.fromJson(data) as T;
    }
    if (t == _i40.UserSettingsDto) {
      return _i40.UserSettingsDto.fromJson(data) as T;
    }
    if (t == _i41.CompleteProfileRequest) {
      return _i41.CompleteProfileRequest.fromJson(data) as T;
    }
    if (t == _i42.ProfileActivityStatsDto) {
      return _i42.ProfileActivityStatsDto.fromJson(data) as T;
    }
    if (t == _i43.ProfileMediaPageDto) {
      return _i43.ProfileMediaPageDto.fromJson(data) as T;
    }
    if (t == _i44.ProfileOverviewDto) {
      return _i44.ProfileOverviewDto.fromJson(data) as T;
    }
    if (t == _i45.UpdateUserPreferencesRequest) {
      return _i45.UpdateUserPreferencesRequest.fromJson(data) as T;
    }
    if (t == _i46.UserPreferencesDto) {
      return _i46.UserPreferencesDto.fromJson(data) as T;
    }
    if (t == _i1.getType<_i2.AddMediaToListRequest?>()) {
      return (data != null ? _i2.AddMediaToListRequest.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i3.LibraryBucketDto?>()) {
      return (data != null ? _i3.LibraryBucketDto.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i4.LibraryMediaPageDto?>()) {
      return (data != null ? _i4.LibraryMediaPageDto.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i5.LibraryOverviewDto?>()) {
      return (data != null ? _i5.LibraryOverviewDto.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i6.MarkViewedRequest?>()) {
      return (data != null ? _i6.MarkViewedRequest.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i7.RemoveMediaFromListRequest?>()) {
      return (data != null
              ? _i7.RemoveMediaFromListRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _i1.getType<_i8.SetMediaRatingRequest?>()) {
      return (data != null ? _i8.SetMediaRatingRequest.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i9.SetMediaVisibilityRequest?>()) {
      return (data != null
              ? _i9.SetMediaVisibilityRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _i1.getType<_i10.ToggleFavoriteRequest?>()) {
      return (data != null ? _i10.ToggleFavoriteRequest.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i11.Greeting?>()) {
      return (data != null ? _i11.Greeting.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i12.RecommendationAlgorithmOptionDto?>()) {
      return (data != null
              ? _i12.RecommendationAlgorithmOptionDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _i1.getType<_i13.RecommendationCardDto?>()) {
      return (data != null ? _i13.RecommendationCardDto.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i14.RecommendationConfigDto?>()) {
      return (data != null ? _i14.RecommendationConfigDto.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i15.RecommendationFeedDto?>()) {
      return (data != null ? _i15.RecommendationFeedDto.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i16.RecommendationFeedRequest?>()) {
      return (data != null
              ? _i16.RecommendationFeedRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _i1.getType<_i17.RecommendationFilterOptionDto?>()) {
      return (data != null
              ? _i17.RecommendationFilterOptionDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _i1.getType<_i18.RecommendationRateRequest?>()) {
      return (data != null
              ? _i18.RecommendationRateRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _i1.getType<_i19.RecommendationSwipeRequest?>()) {
      return (data != null
              ? _i19.RecommendationSwipeRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _i1.getType<_i20.MediaSearchFilterOptionDto?>()) {
      return (data != null
              ? _i20.MediaSearchFilterOptionDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _i1.getType<_i21.MediaSearchFiltersDto?>()) {
      return (data != null ? _i21.MediaSearchFiltersDto.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i22.MediaSearchItemDto?>()) {
      return (data != null ? _i22.MediaSearchItemDto.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i23.MediaSearchPageDto?>()) {
      return (data != null ? _i23.MediaSearchPageDto.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i24.MediaSearchRequest?>()) {
      return (data != null ? _i24.MediaSearchRequest.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i25.AppApiException?>()) {
      return (data != null ? _i25.AppApiException.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i26.AppBootstrap?>()) {
      return (data != null ? _i26.AppBootstrap.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i27.CreateMediaCommentRequest?>()) {
      return (data != null
              ? _i27.CreateMediaCommentRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _i1.getType<_i28.CreateUserListRequest?>()) {
      return (data != null ? _i28.CreateUserListRequest.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i29.CurrentUserProfile?>()) {
      return (data != null ? _i29.CurrentUserProfile.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i30.DeleteUserListRequest?>()) {
      return (data != null ? _i30.DeleteUserListRequest.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i31.HomeFeedDto?>()) {
      return (data != null ? _i31.HomeFeedDto.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i32.HomeMediaCardDto?>()) {
      return (data != null ? _i32.HomeMediaCardDto.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i33.HomeSectionDto?>()) {
      return (data != null ? _i33.HomeSectionDto.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i34.MediaCommentItemDto?>()) {
      return (data != null ? _i34.MediaCommentItemDto.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i35.MediaCommentsPageDto?>()) {
      return (data != null ? _i35.MediaCommentsPageDto.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i36.MediaDetailDto?>()) {
      return (data != null ? _i36.MediaDetailDto.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i37.MediaExternalLinkDto?>()) {
      return (data != null ? _i37.MediaExternalLinkDto.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i38.RenameUserListRequest?>()) {
      return (data != null ? _i38.RenameUserListRequest.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i39.UpdateMediaCommentRequest?>()) {
      return (data != null
              ? _i39.UpdateMediaCommentRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _i1.getType<_i40.UserSettingsDto?>()) {
      return (data != null ? _i40.UserSettingsDto.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i41.CompleteProfileRequest?>()) {
      return (data != null ? _i41.CompleteProfileRequest.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i42.ProfileActivityStatsDto?>()) {
      return (data != null ? _i42.ProfileActivityStatsDto.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i43.ProfileMediaPageDto?>()) {
      return (data != null ? _i43.ProfileMediaPageDto.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i44.ProfileOverviewDto?>()) {
      return (data != null ? _i44.ProfileOverviewDto.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i45.UpdateUserPreferencesRequest?>()) {
      return (data != null
              ? _i45.UpdateUserPreferencesRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _i1.getType<_i46.UserPreferencesDto?>()) {
      return (data != null ? _i46.UserPreferencesDto.fromJson(data) : null)
          as T;
    }
    if (t == List<_i32.HomeMediaCardDto>) {
      return (data as List)
              .map((e) => deserialize<_i32.HomeMediaCardDto>(e))
              .toList()
          as T;
    }
    if (t == List<_i3.LibraryBucketDto>) {
      return (data as List)
              .map((e) => deserialize<_i3.LibraryBucketDto>(e))
              .toList()
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_i12.RecommendationAlgorithmOptionDto>) {
      return (data as List)
              .map((e) => deserialize<_i12.RecommendationAlgorithmOptionDto>(e))
              .toList()
          as T;
    }
    if (t == List<_i17.RecommendationFilterOptionDto>) {
      return (data as List)
              .map((e) => deserialize<_i17.RecommendationFilterOptionDto>(e))
              .toList()
          as T;
    }
    if (t == List<_i13.RecommendationCardDto>) {
      return (data as List)
              .map((e) => deserialize<_i13.RecommendationCardDto>(e))
              .toList()
          as T;
    }
    if (t == List<_i20.MediaSearchFilterOptionDto>) {
      return (data as List)
              .map((e) => deserialize<_i20.MediaSearchFilterOptionDto>(e))
              .toList()
          as T;
    }
    if (t == List<_i22.MediaSearchItemDto>) {
      return (data as List)
              .map((e) => deserialize<_i22.MediaSearchItemDto>(e))
              .toList()
          as T;
    }
    if (t == List<_i33.HomeSectionDto>) {
      return (data as List)
              .map((e) => deserialize<_i33.HomeSectionDto>(e))
              .toList()
          as T;
    }
    if (t == List<_i34.MediaCommentItemDto>) {
      return (data as List)
              .map((e) => deserialize<_i34.MediaCommentItemDto>(e))
              .toList()
          as T;
    }
    if (t == List<_i37.MediaExternalLinkDto>) {
      return (data as List)
              .map((e) => deserialize<_i37.MediaExternalLinkDto>(e))
              .toList()
          as T;
    }
    if (t == List<_i47.LibraryBucketDto>) {
      return (data as List)
              .map((e) => deserialize<_i47.LibraryBucketDto>(e))
              .toList()
          as T;
    }
    try {
      return _i48.Protocol().deserialize<T>(data, t);
    } on _i1.DeserializationTypeNotFoundException catch (_) {}
    try {
      return _i49.Protocol().deserialize<T>(data, t);
    } on _i1.DeserializationTypeNotFoundException catch (_) {}
    try {
      return _i50.Protocol().deserialize<T>(data, t);
    } on _i1.DeserializationTypeNotFoundException catch (_) {}
    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _i2.AddMediaToListRequest => 'AddMediaToListRequest',
      _i3.LibraryBucketDto => 'LibraryBucketDto',
      _i4.LibraryMediaPageDto => 'LibraryMediaPageDto',
      _i5.LibraryOverviewDto => 'LibraryOverviewDto',
      _i6.MarkViewedRequest => 'MarkViewedRequest',
      _i7.RemoveMediaFromListRequest => 'RemoveMediaFromListRequest',
      _i8.SetMediaRatingRequest => 'SetMediaRatingRequest',
      _i9.SetMediaVisibilityRequest => 'SetMediaVisibilityRequest',
      _i10.ToggleFavoriteRequest => 'ToggleFavoriteRequest',
      _i11.Greeting => 'Greeting',
      _i12.RecommendationAlgorithmOptionDto =>
        'RecommendationAlgorithmOptionDto',
      _i13.RecommendationCardDto => 'RecommendationCardDto',
      _i14.RecommendationConfigDto => 'RecommendationConfigDto',
      _i15.RecommendationFeedDto => 'RecommendationFeedDto',
      _i16.RecommendationFeedRequest => 'RecommendationFeedRequest',
      _i17.RecommendationFilterOptionDto => 'RecommendationFilterOptionDto',
      _i18.RecommendationRateRequest => 'RecommendationRateRequest',
      _i19.RecommendationSwipeRequest => 'RecommendationSwipeRequest',
      _i20.MediaSearchFilterOptionDto => 'MediaSearchFilterOptionDto',
      _i21.MediaSearchFiltersDto => 'MediaSearchFiltersDto',
      _i22.MediaSearchItemDto => 'MediaSearchItemDto',
      _i23.MediaSearchPageDto => 'MediaSearchPageDto',
      _i24.MediaSearchRequest => 'MediaSearchRequest',
      _i25.AppApiException => 'AppApiException',
      _i26.AppBootstrap => 'AppBootstrap',
      _i27.CreateMediaCommentRequest => 'CreateMediaCommentRequest',
      _i28.CreateUserListRequest => 'CreateUserListRequest',
      _i29.CurrentUserProfile => 'CurrentUserProfile',
      _i30.DeleteUserListRequest => 'DeleteUserListRequest',
      _i31.HomeFeedDto => 'HomeFeedDto',
      _i32.HomeMediaCardDto => 'HomeMediaCardDto',
      _i33.HomeSectionDto => 'HomeSectionDto',
      _i34.MediaCommentItemDto => 'MediaCommentItemDto',
      _i35.MediaCommentsPageDto => 'MediaCommentsPageDto',
      _i36.MediaDetailDto => 'MediaDetailDto',
      _i37.MediaExternalLinkDto => 'MediaExternalLinkDto',
      _i38.RenameUserListRequest => 'RenameUserListRequest',
      _i39.UpdateMediaCommentRequest => 'UpdateMediaCommentRequest',
      _i40.UserSettingsDto => 'UserSettingsDto',
      _i41.CompleteProfileRequest => 'CompleteProfileRequest',
      _i42.ProfileActivityStatsDto => 'ProfileActivityStatsDto',
      _i43.ProfileMediaPageDto => 'ProfileMediaPageDto',
      _i44.ProfileOverviewDto => 'ProfileOverviewDto',
      _i45.UpdateUserPreferencesRequest => 'UpdateUserPreferencesRequest',
      _i46.UserPreferencesDto => 'UserPreferencesDto',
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
      case _i2.AddMediaToListRequest():
        return 'AddMediaToListRequest';
      case _i3.LibraryBucketDto():
        return 'LibraryBucketDto';
      case _i4.LibraryMediaPageDto():
        return 'LibraryMediaPageDto';
      case _i5.LibraryOverviewDto():
        return 'LibraryOverviewDto';
      case _i6.MarkViewedRequest():
        return 'MarkViewedRequest';
      case _i7.RemoveMediaFromListRequest():
        return 'RemoveMediaFromListRequest';
      case _i8.SetMediaRatingRequest():
        return 'SetMediaRatingRequest';
      case _i9.SetMediaVisibilityRequest():
        return 'SetMediaVisibilityRequest';
      case _i10.ToggleFavoriteRequest():
        return 'ToggleFavoriteRequest';
      case _i11.Greeting():
        return 'Greeting';
      case _i12.RecommendationAlgorithmOptionDto():
        return 'RecommendationAlgorithmOptionDto';
      case _i13.RecommendationCardDto():
        return 'RecommendationCardDto';
      case _i14.RecommendationConfigDto():
        return 'RecommendationConfigDto';
      case _i15.RecommendationFeedDto():
        return 'RecommendationFeedDto';
      case _i16.RecommendationFeedRequest():
        return 'RecommendationFeedRequest';
      case _i17.RecommendationFilterOptionDto():
        return 'RecommendationFilterOptionDto';
      case _i18.RecommendationRateRequest():
        return 'RecommendationRateRequest';
      case _i19.RecommendationSwipeRequest():
        return 'RecommendationSwipeRequest';
      case _i20.MediaSearchFilterOptionDto():
        return 'MediaSearchFilterOptionDto';
      case _i21.MediaSearchFiltersDto():
        return 'MediaSearchFiltersDto';
      case _i22.MediaSearchItemDto():
        return 'MediaSearchItemDto';
      case _i23.MediaSearchPageDto():
        return 'MediaSearchPageDto';
      case _i24.MediaSearchRequest():
        return 'MediaSearchRequest';
      case _i25.AppApiException():
        return 'AppApiException';
      case _i26.AppBootstrap():
        return 'AppBootstrap';
      case _i27.CreateMediaCommentRequest():
        return 'CreateMediaCommentRequest';
      case _i28.CreateUserListRequest():
        return 'CreateUserListRequest';
      case _i29.CurrentUserProfile():
        return 'CurrentUserProfile';
      case _i30.DeleteUserListRequest():
        return 'DeleteUserListRequest';
      case _i31.HomeFeedDto():
        return 'HomeFeedDto';
      case _i32.HomeMediaCardDto():
        return 'HomeMediaCardDto';
      case _i33.HomeSectionDto():
        return 'HomeSectionDto';
      case _i34.MediaCommentItemDto():
        return 'MediaCommentItemDto';
      case _i35.MediaCommentsPageDto():
        return 'MediaCommentsPageDto';
      case _i36.MediaDetailDto():
        return 'MediaDetailDto';
      case _i37.MediaExternalLinkDto():
        return 'MediaExternalLinkDto';
      case _i38.RenameUserListRequest():
        return 'RenameUserListRequest';
      case _i39.UpdateMediaCommentRequest():
        return 'UpdateMediaCommentRequest';
      case _i40.UserSettingsDto():
        return 'UserSettingsDto';
      case _i41.CompleteProfileRequest():
        return 'CompleteProfileRequest';
      case _i42.ProfileActivityStatsDto():
        return 'ProfileActivityStatsDto';
      case _i43.ProfileMediaPageDto():
        return 'ProfileMediaPageDto';
      case _i44.ProfileOverviewDto():
        return 'ProfileOverviewDto';
      case _i45.UpdateUserPreferencesRequest():
        return 'UpdateUserPreferencesRequest';
      case _i46.UserPreferencesDto():
        return 'UserPreferencesDto';
    }
    className = _i48.Protocol().getClassNameForObject(data);
    if (className != null) {
      return 'serverpod_auth_idp.$className';
    }
    className = _i49.Protocol().getClassNameForObject(data);
    if (className != null) {
      return 'serverpod_admin.$className';
    }
    className = _i50.Protocol().getClassNameForObject(data);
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
    if (dataClassName == 'AddMediaToListRequest') {
      return deserialize<_i2.AddMediaToListRequest>(data['data']);
    }
    if (dataClassName == 'LibraryBucketDto') {
      return deserialize<_i3.LibraryBucketDto>(data['data']);
    }
    if (dataClassName == 'LibraryMediaPageDto') {
      return deserialize<_i4.LibraryMediaPageDto>(data['data']);
    }
    if (dataClassName == 'LibraryOverviewDto') {
      return deserialize<_i5.LibraryOverviewDto>(data['data']);
    }
    if (dataClassName == 'MarkViewedRequest') {
      return deserialize<_i6.MarkViewedRequest>(data['data']);
    }
    if (dataClassName == 'RemoveMediaFromListRequest') {
      return deserialize<_i7.RemoveMediaFromListRequest>(data['data']);
    }
    if (dataClassName == 'SetMediaRatingRequest') {
      return deserialize<_i8.SetMediaRatingRequest>(data['data']);
    }
    if (dataClassName == 'SetMediaVisibilityRequest') {
      return deserialize<_i9.SetMediaVisibilityRequest>(data['data']);
    }
    if (dataClassName == 'ToggleFavoriteRequest') {
      return deserialize<_i10.ToggleFavoriteRequest>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_i11.Greeting>(data['data']);
    }
    if (dataClassName == 'RecommendationAlgorithmOptionDto') {
      return deserialize<_i12.RecommendationAlgorithmOptionDto>(data['data']);
    }
    if (dataClassName == 'RecommendationCardDto') {
      return deserialize<_i13.RecommendationCardDto>(data['data']);
    }
    if (dataClassName == 'RecommendationConfigDto') {
      return deserialize<_i14.RecommendationConfigDto>(data['data']);
    }
    if (dataClassName == 'RecommendationFeedDto') {
      return deserialize<_i15.RecommendationFeedDto>(data['data']);
    }
    if (dataClassName == 'RecommendationFeedRequest') {
      return deserialize<_i16.RecommendationFeedRequest>(data['data']);
    }
    if (dataClassName == 'RecommendationFilterOptionDto') {
      return deserialize<_i17.RecommendationFilterOptionDto>(data['data']);
    }
    if (dataClassName == 'RecommendationRateRequest') {
      return deserialize<_i18.RecommendationRateRequest>(data['data']);
    }
    if (dataClassName == 'RecommendationSwipeRequest') {
      return deserialize<_i19.RecommendationSwipeRequest>(data['data']);
    }
    if (dataClassName == 'MediaSearchFilterOptionDto') {
      return deserialize<_i20.MediaSearchFilterOptionDto>(data['data']);
    }
    if (dataClassName == 'MediaSearchFiltersDto') {
      return deserialize<_i21.MediaSearchFiltersDto>(data['data']);
    }
    if (dataClassName == 'MediaSearchItemDto') {
      return deserialize<_i22.MediaSearchItemDto>(data['data']);
    }
    if (dataClassName == 'MediaSearchPageDto') {
      return deserialize<_i23.MediaSearchPageDto>(data['data']);
    }
    if (dataClassName == 'MediaSearchRequest') {
      return deserialize<_i24.MediaSearchRequest>(data['data']);
    }
    if (dataClassName == 'AppApiException') {
      return deserialize<_i25.AppApiException>(data['data']);
    }
    if (dataClassName == 'AppBootstrap') {
      return deserialize<_i26.AppBootstrap>(data['data']);
    }
    if (dataClassName == 'CreateMediaCommentRequest') {
      return deserialize<_i27.CreateMediaCommentRequest>(data['data']);
    }
    if (dataClassName == 'CreateUserListRequest') {
      return deserialize<_i28.CreateUserListRequest>(data['data']);
    }
    if (dataClassName == 'CurrentUserProfile') {
      return deserialize<_i29.CurrentUserProfile>(data['data']);
    }
    if (dataClassName == 'DeleteUserListRequest') {
      return deserialize<_i30.DeleteUserListRequest>(data['data']);
    }
    if (dataClassName == 'HomeFeedDto') {
      return deserialize<_i31.HomeFeedDto>(data['data']);
    }
    if (dataClassName == 'HomeMediaCardDto') {
      return deserialize<_i32.HomeMediaCardDto>(data['data']);
    }
    if (dataClassName == 'HomeSectionDto') {
      return deserialize<_i33.HomeSectionDto>(data['data']);
    }
    if (dataClassName == 'MediaCommentItemDto') {
      return deserialize<_i34.MediaCommentItemDto>(data['data']);
    }
    if (dataClassName == 'MediaCommentsPageDto') {
      return deserialize<_i35.MediaCommentsPageDto>(data['data']);
    }
    if (dataClassName == 'MediaDetailDto') {
      return deserialize<_i36.MediaDetailDto>(data['data']);
    }
    if (dataClassName == 'MediaExternalLinkDto') {
      return deserialize<_i37.MediaExternalLinkDto>(data['data']);
    }
    if (dataClassName == 'RenameUserListRequest') {
      return deserialize<_i38.RenameUserListRequest>(data['data']);
    }
    if (dataClassName == 'UpdateMediaCommentRequest') {
      return deserialize<_i39.UpdateMediaCommentRequest>(data['data']);
    }
    if (dataClassName == 'UserSettingsDto') {
      return deserialize<_i40.UserSettingsDto>(data['data']);
    }
    if (dataClassName == 'CompleteProfileRequest') {
      return deserialize<_i41.CompleteProfileRequest>(data['data']);
    }
    if (dataClassName == 'ProfileActivityStatsDto') {
      return deserialize<_i42.ProfileActivityStatsDto>(data['data']);
    }
    if (dataClassName == 'ProfileMediaPageDto') {
      return deserialize<_i43.ProfileMediaPageDto>(data['data']);
    }
    if (dataClassName == 'ProfileOverviewDto') {
      return deserialize<_i44.ProfileOverviewDto>(data['data']);
    }
    if (dataClassName == 'UpdateUserPreferencesRequest') {
      return deserialize<_i45.UpdateUserPreferencesRequest>(data['data']);
    }
    if (dataClassName == 'UserPreferencesDto') {
      return deserialize<_i46.UserPreferencesDto>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      data['className'] = dataClassName.substring(19);
      return _i48.Protocol().deserializeByClassName(data);
    }
    if (dataClassName.startsWith('serverpod_admin.')) {
      data['className'] = dataClassName.substring(16);
      return _i49.Protocol().deserializeByClassName(data);
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      data['className'] = dataClassName.substring(20);
      return _i50.Protocol().deserializeByClassName(data);
    }
    return super.deserializeByClassName(data);
  }
}
