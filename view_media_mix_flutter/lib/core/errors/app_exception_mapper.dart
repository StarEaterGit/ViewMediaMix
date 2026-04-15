import 'package:flutter/widgets.dart';
import 'package:view_media_mix_client/view_media_mix_client.dart';

import '../i18n/l10n.dart';

abstract final class AppExceptionMapper {
  static String map(BuildContext context, Object error) {
    final l10n = context.l10n;

    if (error is AppApiException) {
      switch (error.code) {
        case 'nickname_taken':
          return l10n.errorNicknameTaken;
        case 'nickname_invalid':
          return l10n.errorNicknameInvalid;
        case 'country_invalid':
          return l10n.errorCountryInvalid;
        case 'birth_date_invalid':
          return l10n.errorBirthDateInvalid;
        case 'unauthorized':
          return l10n.errorUnauthorized;
        case 'list_not_found':
          return l10n.errorListNotFound;
        case 'invalid_list_id':
          return l10n.errorListInvalidId;
        case 'invalid_list_name':
          return l10n.errorListInvalidName;
        case 'invalid_comment_id':
          return l10n.errorCommentInvalidId;
        case 'comment_not_found':
          return l10n.errorCommentNotFound;
        case 'comment_forbidden':
          return l10n.errorCommentForbidden;
        case 'invalid_comment_body':
          return l10n.errorCommentInvalidBody;
        case 'review_already_exists':
          return l10n.errorCommentReviewExists;
        case 'invalid_recommendation_id':
          return l10n.errorRecommendationInvalidId;
        case 'recommendation_not_found':
          return l10n.errorRecommendationNotFound;
        case 'invalid_rating_score':
          return l10n.errorGeneric;
      }
    }

    final text = error.toString();
    final normalized = text.toLowerCase();

    if (text.contains('invalidCredentials')) {
      return l10n.errorInvalidCredentials;
    }
    if (text.contains('AlreadyRegistered')) {
      return l10n.errorEmailAlreadyRegistered;
    }
    if (text.contains('InvalidVerificationCode')) {
      return l10n.errorInvalidVerificationCode;
    }
    if (text.contains('VerificationExpired')) {
      return l10n.errorVerificationExpired;
    }

    final isConnectionIssue = normalized.contains('socketexception') ||
        normalized.contains('connection failed') ||
        normalized.contains('network is unreachable') ||
        normalized.contains('connection refused') ||
        normalized.contains('failed host lookup') ||
        normalized.contains('timed out') ||
        normalized.contains('statuscode = -1') ||
        normalized.contains('serverpodclientexception');

    if (isConnectionIssue) {
      return l10n.errorServiceUnavailable;
    }

    return l10n.errorGeneric;
  }
}