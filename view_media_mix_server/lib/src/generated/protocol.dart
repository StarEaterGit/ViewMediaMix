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
import 'package:serverpod/serverpod.dart' as _i1;
import 'package:serverpod/protocol.dart' as _i2;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _i3;
import 'package:serverpod_admin_server/serverpod_admin_server.dart' as _i4;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _i5;
import 'ai/ai_provider_config.dart' as _i6;
import 'ai/dto/ai_chat_bootstrap_dto.dart' as _i7;
import 'ai/dto/ai_chat_request.dart' as _i8;
import 'ai/dto/ai_chat_response.dart' as _i9;
import 'ai/dto/ai_chat_result_item_dto.dart' as _i10;
import 'ai/dto/ai_chat_source_dto.dart' as _i11;
import 'ai/dto/ai_provider_config_dto.dart' as _i12;
import 'ai/dto/ai_provider_descriptor.dart' as _i13;
import 'ai/dto/ai_provider_field_descriptor.dart' as _i14;
import 'ai/dto/ai_provider_settings_bundle.dart' as _i15;
import 'ai/dto/ai_similar_media_response_dto.dart' as _i16;
import 'ai/dto/delete_ai_provider_config_request.dart' as _i17;
import 'ai/dto/save_ai_chat_result_request.dart' as _i18;
import 'ai/dto/save_ai_provider_config_request.dart' as _i19;
import 'ai/dto/test_ai_provider_config_request.dart' as _i20;
import 'ai/dto/test_ai_provider_config_result_dto.dart' as _i21;
import 'catalog/dto/add_media_to_list_request.dart' as _i22;
import 'catalog/dto/library_bucket_dto.dart' as _i23;
import 'catalog/dto/library_media_page_dto.dart' as _i24;
import 'catalog/dto/library_overview_dto.dart' as _i25;
import 'catalog/dto/mark_viewed_request.dart' as _i26;
import 'catalog/dto/remove_media_from_list_request.dart' as _i27;
import 'catalog/dto/set_media_rating_request.dart' as _i28;
import 'catalog/dto/set_media_visibility_request.dart' as _i29;
import 'catalog/dto/toggle_favorite_request.dart' as _i30;
import 'catalog/external_provider.dart' as _i31;
import 'catalog/external_provider_translation.dart' as _i32;
import 'catalog/genre.dart' as _i33;
import 'catalog/genre_translation.dart' as _i34;
import 'catalog/media_alias.dart' as _i35;
import 'catalog/media_country_policy.dart' as _i36;
import 'catalog/media_external_link.dart' as _i37;
import 'catalog/media_frame.dart' as _i38;
import 'catalog/media_genre.dart' as _i39;
import 'catalog/media_item.dart' as _i40;
import 'catalog/media_translation.dart' as _i41;
import 'catalog/media_type.dart' as _i42;
import 'catalog/media_type_translation.dart' as _i43;
import 'greeting.dart' as _i44;
import 'interaction/media_comment.dart' as _i45;
import 'interaction/media_rating.dart' as _i46;
import 'interaction/user_list.dart' as _i47;
import 'interaction/user_list_item.dart' as _i48;
import 'interaction/user_media_state.dart' as _i49;
import 'recommendation/dto/recommendation_algorithm_option.dart' as _i50;
import 'recommendation/dto/recommendation_card.dart' as _i51;
import 'recommendation/dto/recommendation_config.dart' as _i52;
import 'recommendation/dto/recommendation_feed.dart' as _i53;
import 'recommendation/dto/recommendation_feed_request.dart' as _i54;
import 'recommendation/dto/recommendation_filter_option.dart' as _i55;
import 'recommendation/dto/recommendation_rate_request.dart' as _i56;
import 'recommendation/dto/recommendation_swipe_request.dart' as _i57;
import 'recommendation/media_feature_profile.dart' as _i58;
import 'recommendation/recommendation_batch.dart' as _i59;
import 'recommendation/user_recommendation.dart' as _i60;
import 'recommendation/user_taste_profile.dart' as _i61;
import 'search/media_search_filter_option_dto.dart' as _i62;
import 'search/media_search_filters_dto.dart' as _i63;
import 'search/media_search_item_dto.dart' as _i64;
import 'search/media_search_page_dto.dart' as _i65;
import 'search/media_search_request.dart' as _i66;
import 'shared/app_api_exception.dart' as _i67;
import 'shared/app_bootstrap.dart' as _i68;
import 'shared/create_media_comment_request.dart' as _i69;
import 'shared/create_user_list_request.dart' as _i70;
import 'shared/current_user_profile.dart' as _i71;
import 'shared/delete_user_list_request.dart' as _i72;
import 'shared/home_feed_dto.dart' as _i73;
import 'shared/home_media_card_dto.dart' as _i74;
import 'shared/home_section_dto.dart' as _i75;
import 'shared/media_comment_item_dto.dart' as _i76;
import 'shared/media_comments_page_dto.dart' as _i77;
import 'shared/media_detail_dto.dart' as _i78;
import 'shared/media_external_link_dto.dart' as _i79;
import 'shared/rename_user_list_request.dart' as _i80;
import 'shared/update_media_comment_request.dart' as _i81;
import 'shared/user_settings_dto.dart' as _i82;
import 'user_profile/complete_profile_request.dart' as _i83;
import 'user_profile/dto/profile_activity_stats.dart' as _i84;
import 'user_profile/dto/profile_media_page.dart' as _i85;
import 'user_profile/dto/profile_overview.dart' as _i86;
import 'user_profile/dto/update_user_preferences_request.dart' as _i87;
import 'user_profile/dto/user_preferences.dart' as _i88;
import 'user_profile/user_profile_extra.dart' as _i89;
import 'user_profile/user_settings.dart' as _i90;
import 'package:view_media_mix_server/src/generated/catalog/dto/library_bucket_dto.dart'
    as _i91;
export 'ai/ai_provider_config.dart';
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
export 'catalog/external_provider.dart';
export 'catalog/external_provider_translation.dart';
export 'catalog/genre.dart';
export 'catalog/genre_translation.dart';
export 'catalog/media_alias.dart';
export 'catalog/media_country_policy.dart';
export 'catalog/media_external_link.dart';
export 'catalog/media_frame.dart';
export 'catalog/media_genre.dart';
export 'catalog/media_item.dart';
export 'catalog/media_translation.dart';
export 'catalog/media_type.dart';
export 'catalog/media_type_translation.dart';
export 'greeting.dart';
export 'interaction/media_comment.dart';
export 'interaction/media_rating.dart';
export 'interaction/user_list.dart';
export 'interaction/user_list_item.dart';
export 'interaction/user_media_state.dart';
export 'recommendation/dto/recommendation_algorithm_option.dart';
export 'recommendation/dto/recommendation_card.dart';
export 'recommendation/dto/recommendation_config.dart';
export 'recommendation/dto/recommendation_feed.dart';
export 'recommendation/dto/recommendation_feed_request.dart';
export 'recommendation/dto/recommendation_filter_option.dart';
export 'recommendation/dto/recommendation_rate_request.dart';
export 'recommendation/dto/recommendation_swipe_request.dart';
export 'recommendation/media_feature_profile.dart';
export 'recommendation/recommendation_batch.dart';
export 'recommendation/user_recommendation.dart';
export 'recommendation/user_taste_profile.dart';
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
export 'user_profile/user_profile_extra.dart';
export 'user_profile/user_settings.dart';

class Protocol extends _i1.SerializationManagerServer {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  static final List<_i2.TableDefinition> targetTableDefinitions = [
    _i2.TableDefinition(
      name: 'ai_provider_config',
      dartName: 'AiProviderConfig',
      schema: 'public',
      module: 'view_media_mix',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'gen_random_uuid_v7()',
        ),
        _i2.ColumnDefinition(
          name: 'userProfileId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'providerCode',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'modelCode',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'encryptedSecretJson',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'additionalInstructions',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'isEnabled',
          columnType: _i2.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _i2.ColumnDefinition(
          name: 'isDefault',
          columnType: _i2.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'CURRENT_TIMESTAMP',
        ),
        _i2.ColumnDefinition(
          name: 'updatedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'CURRENT_TIMESTAMP',
        ),
        _i2.ColumnDefinition(
          name: 'lastUsedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
      ],
      foreignKeys: [
        _i2.ForeignKeyDefinition(
          constraintName: 'ai_provider_config_fk_0',
          columns: ['userProfileId'],
          referenceTable: 'user_profile_extra',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'ai_provider_config_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'ai_provider_config_user_provider_model_unique_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'userProfileId',
            ),
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'providerCode',
            ),
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'modelCode',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _i2.IndexDefinition(
          indexName: 'ai_provider_config_user_default_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'userProfileId',
            ),
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'isDefault',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'external_provider',
      dartName: 'ExternalProvider',
      schema: 'public',
      module: 'view_media_mix',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'gen_random_uuid_v7()',
        ),
        _i2.ColumnDefinition(
          name: 'code',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'providerType',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'isActive',
          columnType: _i2.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'external_provider_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'external_provider_code_unique_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'code',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'external_provider_translation',
      dartName: 'ExternalProviderTranslation',
      schema: 'public',
      module: 'view_media_mix',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'gen_random_uuid_v7()',
        ),
        _i2.ColumnDefinition(
          name: 'providerId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'locale',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'name',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
      ],
      foreignKeys: [
        _i2.ForeignKeyDefinition(
          constraintName: 'external_provider_translation_fk_0',
          columns: ['providerId'],
          referenceTable: 'external_provider',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'external_provider_translation_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'external_provider_translation_unique_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'providerId',
            ),
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'locale',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'genre',
      dartName: 'Genre',
      schema: 'public',
      module: 'view_media_mix',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'gen_random_uuid_v7()',
        ),
        _i2.ColumnDefinition(
          name: 'code',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'isActive',
          columnType: _i2.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _i2.ColumnDefinition(
          name: 'sortOrder',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _i2.ColumnDefinition(
          name: 'isSensitiveGenre',
          columnType: _i2.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'genre_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'genre_code_unique_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'code',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _i2.IndexDefinition(
          indexName: 'genre_active_sort_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'isActive',
            ),
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'sortOrder',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'genre_translation',
      dartName: 'GenreTranslation',
      schema: 'public',
      module: 'view_media_mix',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'gen_random_uuid_v7()',
        ),
        _i2.ColumnDefinition(
          name: 'genreId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'locale',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'name',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'description',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
      ],
      foreignKeys: [
        _i2.ForeignKeyDefinition(
          constraintName: 'genre_translation_fk_0',
          columns: ['genreId'],
          referenceTable: 'genre',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'genre_translation_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'genre_translation_unique_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'genreId',
            ),
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'locale',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'media_alias',
      dartName: 'MediaAlias',
      schema: 'public',
      module: 'view_media_mix',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'gen_random_uuid_v7()',
        ),
        _i2.ColumnDefinition(
          name: 'mediaId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'locale',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'alias',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'isOriginal',
          columnType: _i2.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _i2.ColumnDefinition(
          name: 'isSearchable',
          columnType: _i2.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _i2.ColumnDefinition(
          name: 'priority',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
      ],
      foreignKeys: [
        _i2.ForeignKeyDefinition(
          constraintName: 'media_alias_fk_0',
          columns: ['mediaId'],
          referenceTable: 'media_item',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'media_alias_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'media_alias_alias_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'alias',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _i2.IndexDefinition(
          indexName: 'media_alias_media_priority_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'mediaId',
            ),
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'priority',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'media_comment',
      dartName: 'MediaComment',
      schema: 'public',
      module: 'view_media_mix',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'gen_random_uuid_v7()',
        ),
        _i2.ColumnDefinition(
          name: 'mediaId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'userProfileId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'parentCommentId',
          columnType: _i2.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _i2.ColumnDefinition(
          name: 'body',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'containsSpoiler',
          columnType: _i2.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'CURRENT_TIMESTAMP',
        ),
        _i2.ColumnDefinition(
          name: 'updatedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _i2.ColumnDefinition(
          name: 'deletedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
      ],
      foreignKeys: [
        _i2.ForeignKeyDefinition(
          constraintName: 'media_comment_fk_0',
          columns: ['mediaId'],
          referenceTable: 'media_item',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _i2.ForeignKeyDefinition(
          constraintName: 'media_comment_fk_1',
          columns: ['userProfileId'],
          referenceTable: 'user_profile_extra',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _i2.ForeignKeyDefinition(
          constraintName: 'media_comment_fk_2',
          columns: ['parentCommentId'],
          referenceTable: 'media_comment',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.setNull,
          matchType: null,
        ),
      ],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'media_comment_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'media_comment_media_created_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'mediaId',
            ),
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'createdAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _i2.IndexDefinition(
          indexName: 'media_comment_parent_comment_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'parentCommentId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _i2.IndexDefinition(
          indexName: 'media_comment_user_profile_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'userProfileId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'media_country_policy',
      dartName: 'MediaCountryPolicy',
      schema: 'public',
      module: 'view_media_mix',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'gen_random_uuid_v7()',
        ),
        _i2.ColumnDefinition(
          name: 'mediaId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'countryCode',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'isBlocked',
          columnType: _i2.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _i2.ColumnDefinition(
          name: 'minAgeOverride',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
      ],
      foreignKeys: [
        _i2.ForeignKeyDefinition(
          constraintName: 'media_country_policy_fk_0',
          columns: ['mediaId'],
          referenceTable: 'media_item',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'media_country_policy_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'media_country_policy_unique_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'mediaId',
            ),
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'countryCode',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _i2.IndexDefinition(
          indexName: 'media_country_policy_country_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'countryCode',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'media_external_link',
      dartName: 'MediaExternalLink',
      schema: 'public',
      module: 'view_media_mix',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'gen_random_uuid_v7()',
        ),
        _i2.ColumnDefinition(
          name: 'mediaId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'providerId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'url',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'countryCode',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'label',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'sortOrder',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
      ],
      foreignKeys: [
        _i2.ForeignKeyDefinition(
          constraintName: 'media_external_link_fk_0',
          columns: ['mediaId'],
          referenceTable: 'media_item',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _i2.ForeignKeyDefinition(
          constraintName: 'media_external_link_fk_1',
          columns: ['providerId'],
          referenceTable: 'external_provider',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'media_external_link_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'media_external_link_media_sort_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'mediaId',
            ),
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'sortOrder',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _i2.IndexDefinition(
          indexName: 'media_external_link_provider_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'providerId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'media_feature_profile',
      dartName: 'MediaFeatureProfile',
      schema: 'public',
      module: 'view_media_mix',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'gen_random_uuid_v7()',
        ),
        _i2.ColumnDefinition(
          name: 'mediaId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'featureVectorJson',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'updatedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'CURRENT_TIMESTAMP',
        ),
      ],
      foreignKeys: [
        _i2.ForeignKeyDefinition(
          constraintName: 'media_feature_profile_fk_0',
          columns: ['mediaId'],
          referenceTable: 'media_item',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'media_feature_profile_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'media_feature_profile_media_unique_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'mediaId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'media_frame',
      dartName: 'MediaFrame',
      schema: 'public',
      module: 'view_media_mix',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'gen_random_uuid_v7()',
        ),
        _i2.ColumnDefinition(
          name: 'mediaId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'imageUrl',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'sortOrder',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
      ],
      foreignKeys: [
        _i2.ForeignKeyDefinition(
          constraintName: 'media_frame_fk_0',
          columns: ['mediaId'],
          referenceTable: 'media_item',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'media_frame_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'media_frame_media_sort_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'mediaId',
            ),
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'sortOrder',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'media_genre',
      dartName: 'MediaGenre',
      schema: 'public',
      module: 'view_media_mix',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'gen_random_uuid_v7()',
        ),
        _i2.ColumnDefinition(
          name: 'mediaId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'genreId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'isPrimary',
          columnType: _i2.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _i2.ColumnDefinition(
          name: 'weight',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
      ],
      foreignKeys: [
        _i2.ForeignKeyDefinition(
          constraintName: 'media_genre_fk_0',
          columns: ['mediaId'],
          referenceTable: 'media_item',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _i2.ForeignKeyDefinition(
          constraintName: 'media_genre_fk_1',
          columns: ['genreId'],
          referenceTable: 'genre',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'media_genre_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'media_genre_media_genre_unique_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'mediaId',
            ),
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'genreId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _i2.IndexDefinition(
          indexName: 'media_genre_genre_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'genreId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'media_item',
      dartName: 'MediaItem',
      schema: 'public',
      module: 'view_media_mix',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'gen_random_uuid_v7()',
        ),
        _i2.ColumnDefinition(
          name: 'mediaTypeId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'defaultLocale',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'releaseYear',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _i2.ColumnDefinition(
          name: 'defaultAgeRatingMin',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _i2.ColumnDefinition(
          name: 'trailerUrl',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'posterUrl',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'averageRating',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '0',
        ),
        _i2.ColumnDefinition(
          name: 'ratingsCount',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _i2.ColumnDefinition(
          name: 'commentsCount',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _i2.ColumnDefinition(
          name: 'popularityScore',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '0',
        ),
        _i2.ColumnDefinition(
          name: 'isPublished',
          columnType: _i2.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'CURRENT_TIMESTAMP',
        ),
        _i2.ColumnDefinition(
          name: 'updatedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'CURRENT_TIMESTAMP',
        ),
      ],
      foreignKeys: [
        _i2.ForeignKeyDefinition(
          constraintName: 'media_item_fk_0',
          columns: ['mediaTypeId'],
          referenceTable: 'media_type',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.restrict,
          matchType: null,
        ),
      ],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'media_item_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'media_item_media_type_published_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'mediaTypeId',
            ),
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'isPublished',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _i2.IndexDefinition(
          indexName: 'media_item_popularity_score_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'popularityScore',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _i2.IndexDefinition(
          indexName: 'media_item_release_year_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'releaseYear',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'media_rating',
      dartName: 'MediaRating',
      schema: 'public',
      module: 'view_media_mix',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'gen_random_uuid_v7()',
        ),
        _i2.ColumnDefinition(
          name: 'mediaId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'userProfileId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'score',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'CURRENT_TIMESTAMP',
        ),
        _i2.ColumnDefinition(
          name: 'updatedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'CURRENT_TIMESTAMP',
        ),
      ],
      foreignKeys: [
        _i2.ForeignKeyDefinition(
          constraintName: 'media_rating_fk_0',
          columns: ['mediaId'],
          referenceTable: 'media_item',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _i2.ForeignKeyDefinition(
          constraintName: 'media_rating_fk_1',
          columns: ['userProfileId'],
          referenceTable: 'user_profile_extra',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'media_rating_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'media_rating_media_user_unique_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'mediaId',
            ),
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'userProfileId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _i2.IndexDefinition(
          indexName: 'media_rating_user_profile_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'userProfileId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'media_translation',
      dartName: 'MediaTranslation',
      schema: 'public',
      module: 'view_media_mix',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'gen_random_uuid_v7()',
        ),
        _i2.ColumnDefinition(
          name: 'mediaId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'locale',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'title',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'shortDescription',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'fullDescription',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
      ],
      foreignKeys: [
        _i2.ForeignKeyDefinition(
          constraintName: 'media_translation_fk_0',
          columns: ['mediaId'],
          referenceTable: 'media_item',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'media_translation_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'media_translation_unique_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'mediaId',
            ),
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'locale',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _i2.IndexDefinition(
          indexName: 'media_translation_title_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'title',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'media_type',
      dartName: 'MediaType',
      schema: 'public',
      module: 'view_media_mix',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'gen_random_uuid_v7()',
        ),
        _i2.ColumnDefinition(
          name: 'code',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'isActive',
          columnType: _i2.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _i2.ColumnDefinition(
          name: 'sortOrder',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'media_type_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'media_type_code_unique_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'code',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _i2.IndexDefinition(
          indexName: 'media_type_active_sort_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'isActive',
            ),
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'sortOrder',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'media_type_translation',
      dartName: 'MediaTypeTranslation',
      schema: 'public',
      module: 'view_media_mix',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'gen_random_uuid_v7()',
        ),
        _i2.ColumnDefinition(
          name: 'mediaTypeId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'locale',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'name',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'description',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
      ],
      foreignKeys: [
        _i2.ForeignKeyDefinition(
          constraintName: 'media_type_translation_fk_0',
          columns: ['mediaTypeId'],
          referenceTable: 'media_type',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'media_type_translation_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'media_type_translation_unique_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'mediaTypeId',
            ),
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'locale',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'recommendation_batch',
      dartName: 'RecommendationBatch',
      schema: 'public',
      module: 'view_media_mix',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'gen_random_uuid_v7()',
        ),
        _i2.ColumnDefinition(
          name: 'userProfileId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'algorithm',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'algorithmVersion',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'generatedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'CURRENT_TIMESTAMP',
        ),
      ],
      foreignKeys: [
        _i2.ForeignKeyDefinition(
          constraintName: 'recommendation_batch_fk_0',
          columns: ['userProfileId'],
          referenceTable: 'user_profile_extra',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'recommendation_batch_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'recommendation_batch_user_generated_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'userProfileId',
            ),
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'generatedAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'user_list',
      dartName: 'UserList',
      schema: 'public',
      module: 'view_media_mix',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'gen_random_uuid_v7()',
        ),
        _i2.ColumnDefinition(
          name: 'userProfileId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'name',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'nameNormalized',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'description',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'isPinned',
          columnType: _i2.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'CURRENT_TIMESTAMP',
        ),
        _i2.ColumnDefinition(
          name: 'updatedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'CURRENT_TIMESTAMP',
        ),
      ],
      foreignKeys: [
        _i2.ForeignKeyDefinition(
          constraintName: 'user_list_fk_0',
          columns: ['userProfileId'],
          referenceTable: 'user_profile_extra',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'user_list_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'user_list_user_name_unique_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'userProfileId',
            ),
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'nameNormalized',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _i2.IndexDefinition(
          indexName: 'user_list_user_pinned_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'userProfileId',
            ),
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'isPinned',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'user_list_item',
      dartName: 'UserListItem',
      schema: 'public',
      module: 'view_media_mix',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'gen_random_uuid_v7()',
        ),
        _i2.ColumnDefinition(
          name: 'listId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'mediaId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'addedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'CURRENT_TIMESTAMP',
        ),
        _i2.ColumnDefinition(
          name: 'sortOrder',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _i2.ColumnDefinition(
          name: 'note',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
      ],
      foreignKeys: [
        _i2.ForeignKeyDefinition(
          constraintName: 'user_list_item_fk_0',
          columns: ['listId'],
          referenceTable: 'user_list',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _i2.ForeignKeyDefinition(
          constraintName: 'user_list_item_fk_1',
          columns: ['mediaId'],
          referenceTable: 'media_item',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'user_list_item_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'user_list_item_list_media_unique_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'listId',
            ),
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'mediaId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _i2.IndexDefinition(
          indexName: 'user_list_item_list_sort_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'listId',
            ),
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'sortOrder',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'user_media_state',
      dartName: 'UserMediaState',
      schema: 'public',
      module: 'view_media_mix',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'gen_random_uuid_v7()',
        ),
        _i2.ColumnDefinition(
          name: 'userProfileId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'mediaId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'isFavorite',
          columnType: _i2.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _i2.ColumnDefinition(
          name: 'isHidden',
          columnType: _i2.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _i2.ColumnDefinition(
          name: 'excludeFromRecommendations',
          columnType: _i2.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _i2.ColumnDefinition(
          name: 'lastViewedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _i2.ColumnDefinition(
          name: 'recommendationShownAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _i2.ColumnDefinition(
          name: 'recommendationConsumedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _i2.ColumnDefinition(
          name: 'updatedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'CURRENT_TIMESTAMP',
        ),
      ],
      foreignKeys: [
        _i2.ForeignKeyDefinition(
          constraintName: 'user_media_state_fk_0',
          columns: ['userProfileId'],
          referenceTable: 'user_profile_extra',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _i2.ForeignKeyDefinition(
          constraintName: 'user_media_state_fk_1',
          columns: ['mediaId'],
          referenceTable: 'media_item',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'user_media_state_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'user_media_state_user_media_unique_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'userProfileId',
            ),
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'mediaId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _i2.IndexDefinition(
          indexName: 'user_media_state_user_last_viewed_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'userProfileId',
            ),
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'lastViewedAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _i2.IndexDefinition(
          indexName: 'user_media_state_user_favorite_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'userProfileId',
            ),
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'isFavorite',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _i2.IndexDefinition(
          indexName: 'user_media_state_user_hidden_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'userProfileId',
            ),
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'isHidden',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'user_profile_extra',
      dartName: 'UserProfileExtra',
      schema: 'public',
      module: 'view_media_mix',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'gen_random_uuid_v7()',
        ),
        _i2.ColumnDefinition(
          name: 'authUserId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'nickname',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'nicknameNormalized',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'countryCode',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'birthDate',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _i2.ColumnDefinition(
          name: 'preferredLocale',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'isCompleted',
          columnType: _i2.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'CURRENT_TIMESTAMP',
        ),
        _i2.ColumnDefinition(
          name: 'updatedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'CURRENT_TIMESTAMP',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'user_profile_extra_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'user_profile_extra_auth_user_id_unique_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'authUserId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _i2.IndexDefinition(
          indexName: 'user_profile_extra_nickname_normalized_unique_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'nicknameNormalized',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'user_recommendation',
      dartName: 'UserRecommendation',
      schema: 'public',
      module: 'view_media_mix',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'gen_random_uuid_v7()',
        ),
        _i2.ColumnDefinition(
          name: 'batchId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'userProfileId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'mediaId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'algorithm',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'score',
          columnType: _i2.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _i2.ColumnDefinition(
          name: 'reasonCode',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'generatedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'CURRENT_TIMESTAMP',
        ),
        _i2.ColumnDefinition(
          name: 'shownAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _i2.ColumnDefinition(
          name: 'clickedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _i2.ColumnDefinition(
          name: 'dismissedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
      ],
      foreignKeys: [
        _i2.ForeignKeyDefinition(
          constraintName: 'user_recommendation_fk_0',
          columns: ['batchId'],
          referenceTable: 'recommendation_batch',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _i2.ForeignKeyDefinition(
          constraintName: 'user_recommendation_fk_1',
          columns: ['userProfileId'],
          referenceTable: 'user_profile_extra',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _i2.ForeignKeyDefinition(
          constraintName: 'user_recommendation_fk_2',
          columns: ['mediaId'],
          referenceTable: 'media_item',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'user_recommendation_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'user_recommendation_batch_media_unique_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'batchId',
            ),
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'mediaId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _i2.IndexDefinition(
          indexName: 'user_recommendation_user_generated_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'userProfileId',
            ),
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'generatedAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'user_settings',
      dartName: 'UserSettings',
      schema: 'public',
      module: 'view_media_mix',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'gen_random_uuid_v7()',
        ),
        _i2.ColumnDefinition(
          name: 'userProfileId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'themeMode',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'system\'::text',
        ),
        _i2.ColumnDefinition(
          name: 'interfaceLocale',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'ru\'::text',
        ),
        _i2.ColumnDefinition(
          name: 'showSensitiveGenres',
          columnType: _i2.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _i2.ColumnDefinition(
          name: 'recommendationAlgorithm',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'auto\'::text',
        ),
        _i2.ColumnDefinition(
          name: 'updatedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'CURRENT_TIMESTAMP',
        ),
      ],
      foreignKeys: [
        _i2.ForeignKeyDefinition(
          constraintName: 'user_settings_fk_0',
          columns: ['userProfileId'],
          referenceTable: 'user_profile_extra',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'user_settings_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'user_settings_user_profile_id_unique_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'userProfileId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'user_taste_profile',
      dartName: 'UserTasteProfile',
      schema: 'public',
      module: 'view_media_mix',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'gen_random_uuid_v7()',
        ),
        _i2.ColumnDefinition(
          name: 'userProfileId',
          columnType: _i2.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _i2.ColumnDefinition(
          name: 'genresWeightsJson',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'typesWeightsJson',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'updatedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'CURRENT_TIMESTAMP',
        ),
      ],
      foreignKeys: [
        _i2.ForeignKeyDefinition(
          constraintName: 'user_taste_profile_fk_0',
          columns: ['userProfileId'],
          referenceTable: 'user_profile_extra',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'user_taste_profile_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'user_taste_profile_user_unique_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'userProfileId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    ..._i3.Protocol.targetTableDefinitions,
    ..._i4.Protocol.targetTableDefinitions,
    ..._i5.Protocol.targetTableDefinitions,
    ..._i2.Protocol.targetTableDefinitions,
  ];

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

    if (t == _i6.AiProviderConfig) {
      return _i6.AiProviderConfig.fromJson(data) as T;
    }
    if (t == _i7.AiChatBootstrapDto) {
      return _i7.AiChatBootstrapDto.fromJson(data) as T;
    }
    if (t == _i8.AiChatRequest) {
      return _i8.AiChatRequest.fromJson(data) as T;
    }
    if (t == _i9.AiChatResponse) {
      return _i9.AiChatResponse.fromJson(data) as T;
    }
    if (t == _i10.AiChatResultItemDto) {
      return _i10.AiChatResultItemDto.fromJson(data) as T;
    }
    if (t == _i11.AiChatSourceDto) {
      return _i11.AiChatSourceDto.fromJson(data) as T;
    }
    if (t == _i12.AiProviderConfigDto) {
      return _i12.AiProviderConfigDto.fromJson(data) as T;
    }
    if (t == _i13.AiProviderDescriptor) {
      return _i13.AiProviderDescriptor.fromJson(data) as T;
    }
    if (t == _i14.AiProviderFieldDescriptor) {
      return _i14.AiProviderFieldDescriptor.fromJson(data) as T;
    }
    if (t == _i15.AiProviderSettingsBundle) {
      return _i15.AiProviderSettingsBundle.fromJson(data) as T;
    }
    if (t == _i16.AiSimilarMediaResponseDto) {
      return _i16.AiSimilarMediaResponseDto.fromJson(data) as T;
    }
    if (t == _i17.DeleteAiProviderConfigRequest) {
      return _i17.DeleteAiProviderConfigRequest.fromJson(data) as T;
    }
    if (t == _i18.SaveAiChatResultRequest) {
      return _i18.SaveAiChatResultRequest.fromJson(data) as T;
    }
    if (t == _i19.SaveAiProviderConfigRequest) {
      return _i19.SaveAiProviderConfigRequest.fromJson(data) as T;
    }
    if (t == _i20.TestAiProviderConfigRequest) {
      return _i20.TestAiProviderConfigRequest.fromJson(data) as T;
    }
    if (t == _i21.TestAiProviderConfigResultDto) {
      return _i21.TestAiProviderConfigResultDto.fromJson(data) as T;
    }
    if (t == _i22.AddMediaToListRequest) {
      return _i22.AddMediaToListRequest.fromJson(data) as T;
    }
    if (t == _i23.LibraryBucketDto) {
      return _i23.LibraryBucketDto.fromJson(data) as T;
    }
    if (t == _i24.LibraryMediaPageDto) {
      return _i24.LibraryMediaPageDto.fromJson(data) as T;
    }
    if (t == _i25.LibraryOverviewDto) {
      return _i25.LibraryOverviewDto.fromJson(data) as T;
    }
    if (t == _i26.MarkViewedRequest) {
      return _i26.MarkViewedRequest.fromJson(data) as T;
    }
    if (t == _i27.RemoveMediaFromListRequest) {
      return _i27.RemoveMediaFromListRequest.fromJson(data) as T;
    }
    if (t == _i28.SetMediaRatingRequest) {
      return _i28.SetMediaRatingRequest.fromJson(data) as T;
    }
    if (t == _i29.SetMediaVisibilityRequest) {
      return _i29.SetMediaVisibilityRequest.fromJson(data) as T;
    }
    if (t == _i30.ToggleFavoriteRequest) {
      return _i30.ToggleFavoriteRequest.fromJson(data) as T;
    }
    if (t == _i31.ExternalProvider) {
      return _i31.ExternalProvider.fromJson(data) as T;
    }
    if (t == _i32.ExternalProviderTranslation) {
      return _i32.ExternalProviderTranslation.fromJson(data) as T;
    }
    if (t == _i33.Genre) {
      return _i33.Genre.fromJson(data) as T;
    }
    if (t == _i34.GenreTranslation) {
      return _i34.GenreTranslation.fromJson(data) as T;
    }
    if (t == _i35.MediaAlias) {
      return _i35.MediaAlias.fromJson(data) as T;
    }
    if (t == _i36.MediaCountryPolicy) {
      return _i36.MediaCountryPolicy.fromJson(data) as T;
    }
    if (t == _i37.MediaExternalLink) {
      return _i37.MediaExternalLink.fromJson(data) as T;
    }
    if (t == _i38.MediaFrame) {
      return _i38.MediaFrame.fromJson(data) as T;
    }
    if (t == _i39.MediaGenre) {
      return _i39.MediaGenre.fromJson(data) as T;
    }
    if (t == _i40.MediaItem) {
      return _i40.MediaItem.fromJson(data) as T;
    }
    if (t == _i41.MediaTranslation) {
      return _i41.MediaTranslation.fromJson(data) as T;
    }
    if (t == _i42.MediaType) {
      return _i42.MediaType.fromJson(data) as T;
    }
    if (t == _i43.MediaTypeTranslation) {
      return _i43.MediaTypeTranslation.fromJson(data) as T;
    }
    if (t == _i44.Greeting) {
      return _i44.Greeting.fromJson(data) as T;
    }
    if (t == _i45.MediaComment) {
      return _i45.MediaComment.fromJson(data) as T;
    }
    if (t == _i46.MediaRating) {
      return _i46.MediaRating.fromJson(data) as T;
    }
    if (t == _i47.UserList) {
      return _i47.UserList.fromJson(data) as T;
    }
    if (t == _i48.UserListItem) {
      return _i48.UserListItem.fromJson(data) as T;
    }
    if (t == _i49.UserMediaState) {
      return _i49.UserMediaState.fromJson(data) as T;
    }
    if (t == _i50.RecommendationAlgorithmOptionDto) {
      return _i50.RecommendationAlgorithmOptionDto.fromJson(data) as T;
    }
    if (t == _i51.RecommendationCardDto) {
      return _i51.RecommendationCardDto.fromJson(data) as T;
    }
    if (t == _i52.RecommendationConfigDto) {
      return _i52.RecommendationConfigDto.fromJson(data) as T;
    }
    if (t == _i53.RecommendationFeedDto) {
      return _i53.RecommendationFeedDto.fromJson(data) as T;
    }
    if (t == _i54.RecommendationFeedRequest) {
      return _i54.RecommendationFeedRequest.fromJson(data) as T;
    }
    if (t == _i55.RecommendationFilterOptionDto) {
      return _i55.RecommendationFilterOptionDto.fromJson(data) as T;
    }
    if (t == _i56.RecommendationRateRequest) {
      return _i56.RecommendationRateRequest.fromJson(data) as T;
    }
    if (t == _i57.RecommendationSwipeRequest) {
      return _i57.RecommendationSwipeRequest.fromJson(data) as T;
    }
    if (t == _i58.MediaFeatureProfile) {
      return _i58.MediaFeatureProfile.fromJson(data) as T;
    }
    if (t == _i59.RecommendationBatch) {
      return _i59.RecommendationBatch.fromJson(data) as T;
    }
    if (t == _i60.UserRecommendation) {
      return _i60.UserRecommendation.fromJson(data) as T;
    }
    if (t == _i61.UserTasteProfile) {
      return _i61.UserTasteProfile.fromJson(data) as T;
    }
    if (t == _i62.MediaSearchFilterOptionDto) {
      return _i62.MediaSearchFilterOptionDto.fromJson(data) as T;
    }
    if (t == _i63.MediaSearchFiltersDto) {
      return _i63.MediaSearchFiltersDto.fromJson(data) as T;
    }
    if (t == _i64.MediaSearchItemDto) {
      return _i64.MediaSearchItemDto.fromJson(data) as T;
    }
    if (t == _i65.MediaSearchPageDto) {
      return _i65.MediaSearchPageDto.fromJson(data) as T;
    }
    if (t == _i66.MediaSearchRequest) {
      return _i66.MediaSearchRequest.fromJson(data) as T;
    }
    if (t == _i67.AppApiException) {
      return _i67.AppApiException.fromJson(data) as T;
    }
    if (t == _i68.AppBootstrap) {
      return _i68.AppBootstrap.fromJson(data) as T;
    }
    if (t == _i69.CreateMediaCommentRequest) {
      return _i69.CreateMediaCommentRequest.fromJson(data) as T;
    }
    if (t == _i70.CreateUserListRequest) {
      return _i70.CreateUserListRequest.fromJson(data) as T;
    }
    if (t == _i71.CurrentUserProfile) {
      return _i71.CurrentUserProfile.fromJson(data) as T;
    }
    if (t == _i72.DeleteUserListRequest) {
      return _i72.DeleteUserListRequest.fromJson(data) as T;
    }
    if (t == _i73.HomeFeedDto) {
      return _i73.HomeFeedDto.fromJson(data) as T;
    }
    if (t == _i74.HomeMediaCardDto) {
      return _i74.HomeMediaCardDto.fromJson(data) as T;
    }
    if (t == _i75.HomeSectionDto) {
      return _i75.HomeSectionDto.fromJson(data) as T;
    }
    if (t == _i76.MediaCommentItemDto) {
      return _i76.MediaCommentItemDto.fromJson(data) as T;
    }
    if (t == _i77.MediaCommentsPageDto) {
      return _i77.MediaCommentsPageDto.fromJson(data) as T;
    }
    if (t == _i78.MediaDetailDto) {
      return _i78.MediaDetailDto.fromJson(data) as T;
    }
    if (t == _i79.MediaExternalLinkDto) {
      return _i79.MediaExternalLinkDto.fromJson(data) as T;
    }
    if (t == _i80.RenameUserListRequest) {
      return _i80.RenameUserListRequest.fromJson(data) as T;
    }
    if (t == _i81.UpdateMediaCommentRequest) {
      return _i81.UpdateMediaCommentRequest.fromJson(data) as T;
    }
    if (t == _i82.UserSettingsDto) {
      return _i82.UserSettingsDto.fromJson(data) as T;
    }
    if (t == _i83.CompleteProfileRequest) {
      return _i83.CompleteProfileRequest.fromJson(data) as T;
    }
    if (t == _i84.ProfileActivityStatsDto) {
      return _i84.ProfileActivityStatsDto.fromJson(data) as T;
    }
    if (t == _i85.ProfileMediaPageDto) {
      return _i85.ProfileMediaPageDto.fromJson(data) as T;
    }
    if (t == _i86.ProfileOverviewDto) {
      return _i86.ProfileOverviewDto.fromJson(data) as T;
    }
    if (t == _i87.UpdateUserPreferencesRequest) {
      return _i87.UpdateUserPreferencesRequest.fromJson(data) as T;
    }
    if (t == _i88.UserPreferencesDto) {
      return _i88.UserPreferencesDto.fromJson(data) as T;
    }
    if (t == _i89.UserProfileExtra) {
      return _i89.UserProfileExtra.fromJson(data) as T;
    }
    if (t == _i90.UserSettings) {
      return _i90.UserSettings.fromJson(data) as T;
    }
    if (t == _i1.getType<_i6.AiProviderConfig?>()) {
      return (data != null ? _i6.AiProviderConfig.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i7.AiChatBootstrapDto?>()) {
      return (data != null ? _i7.AiChatBootstrapDto.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i8.AiChatRequest?>()) {
      return (data != null ? _i8.AiChatRequest.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i9.AiChatResponse?>()) {
      return (data != null ? _i9.AiChatResponse.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i10.AiChatResultItemDto?>()) {
      return (data != null ? _i10.AiChatResultItemDto.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i11.AiChatSourceDto?>()) {
      return (data != null ? _i11.AiChatSourceDto.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i12.AiProviderConfigDto?>()) {
      return (data != null ? _i12.AiProviderConfigDto.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i13.AiProviderDescriptor?>()) {
      return (data != null ? _i13.AiProviderDescriptor.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i14.AiProviderFieldDescriptor?>()) {
      return (data != null
              ? _i14.AiProviderFieldDescriptor.fromJson(data)
              : null)
          as T;
    }
    if (t == _i1.getType<_i15.AiProviderSettingsBundle?>()) {
      return (data != null
              ? _i15.AiProviderSettingsBundle.fromJson(data)
              : null)
          as T;
    }
    if (t == _i1.getType<_i16.AiSimilarMediaResponseDto?>()) {
      return (data != null
              ? _i16.AiSimilarMediaResponseDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _i1.getType<_i17.DeleteAiProviderConfigRequest?>()) {
      return (data != null
              ? _i17.DeleteAiProviderConfigRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _i1.getType<_i18.SaveAiChatResultRequest?>()) {
      return (data != null ? _i18.SaveAiChatResultRequest.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i19.SaveAiProviderConfigRequest?>()) {
      return (data != null
              ? _i19.SaveAiProviderConfigRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _i1.getType<_i20.TestAiProviderConfigRequest?>()) {
      return (data != null
              ? _i20.TestAiProviderConfigRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _i1.getType<_i21.TestAiProviderConfigResultDto?>()) {
      return (data != null
              ? _i21.TestAiProviderConfigResultDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _i1.getType<_i22.AddMediaToListRequest?>()) {
      return (data != null ? _i22.AddMediaToListRequest.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i23.LibraryBucketDto?>()) {
      return (data != null ? _i23.LibraryBucketDto.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i24.LibraryMediaPageDto?>()) {
      return (data != null ? _i24.LibraryMediaPageDto.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i25.LibraryOverviewDto?>()) {
      return (data != null ? _i25.LibraryOverviewDto.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i26.MarkViewedRequest?>()) {
      return (data != null ? _i26.MarkViewedRequest.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i27.RemoveMediaFromListRequest?>()) {
      return (data != null
              ? _i27.RemoveMediaFromListRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _i1.getType<_i28.SetMediaRatingRequest?>()) {
      return (data != null ? _i28.SetMediaRatingRequest.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i29.SetMediaVisibilityRequest?>()) {
      return (data != null
              ? _i29.SetMediaVisibilityRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _i1.getType<_i30.ToggleFavoriteRequest?>()) {
      return (data != null ? _i30.ToggleFavoriteRequest.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i31.ExternalProvider?>()) {
      return (data != null ? _i31.ExternalProvider.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i32.ExternalProviderTranslation?>()) {
      return (data != null
              ? _i32.ExternalProviderTranslation.fromJson(data)
              : null)
          as T;
    }
    if (t == _i1.getType<_i33.Genre?>()) {
      return (data != null ? _i33.Genre.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i34.GenreTranslation?>()) {
      return (data != null ? _i34.GenreTranslation.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i35.MediaAlias?>()) {
      return (data != null ? _i35.MediaAlias.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i36.MediaCountryPolicy?>()) {
      return (data != null ? _i36.MediaCountryPolicy.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i37.MediaExternalLink?>()) {
      return (data != null ? _i37.MediaExternalLink.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i38.MediaFrame?>()) {
      return (data != null ? _i38.MediaFrame.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i39.MediaGenre?>()) {
      return (data != null ? _i39.MediaGenre.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i40.MediaItem?>()) {
      return (data != null ? _i40.MediaItem.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i41.MediaTranslation?>()) {
      return (data != null ? _i41.MediaTranslation.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i42.MediaType?>()) {
      return (data != null ? _i42.MediaType.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i43.MediaTypeTranslation?>()) {
      return (data != null ? _i43.MediaTypeTranslation.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i44.Greeting?>()) {
      return (data != null ? _i44.Greeting.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i45.MediaComment?>()) {
      return (data != null ? _i45.MediaComment.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i46.MediaRating?>()) {
      return (data != null ? _i46.MediaRating.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i47.UserList?>()) {
      return (data != null ? _i47.UserList.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i48.UserListItem?>()) {
      return (data != null ? _i48.UserListItem.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i49.UserMediaState?>()) {
      return (data != null ? _i49.UserMediaState.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i50.RecommendationAlgorithmOptionDto?>()) {
      return (data != null
              ? _i50.RecommendationAlgorithmOptionDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _i1.getType<_i51.RecommendationCardDto?>()) {
      return (data != null ? _i51.RecommendationCardDto.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i52.RecommendationConfigDto?>()) {
      return (data != null ? _i52.RecommendationConfigDto.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i53.RecommendationFeedDto?>()) {
      return (data != null ? _i53.RecommendationFeedDto.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i54.RecommendationFeedRequest?>()) {
      return (data != null
              ? _i54.RecommendationFeedRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _i1.getType<_i55.RecommendationFilterOptionDto?>()) {
      return (data != null
              ? _i55.RecommendationFilterOptionDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _i1.getType<_i56.RecommendationRateRequest?>()) {
      return (data != null
              ? _i56.RecommendationRateRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _i1.getType<_i57.RecommendationSwipeRequest?>()) {
      return (data != null
              ? _i57.RecommendationSwipeRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _i1.getType<_i58.MediaFeatureProfile?>()) {
      return (data != null ? _i58.MediaFeatureProfile.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i59.RecommendationBatch?>()) {
      return (data != null ? _i59.RecommendationBatch.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i60.UserRecommendation?>()) {
      return (data != null ? _i60.UserRecommendation.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i61.UserTasteProfile?>()) {
      return (data != null ? _i61.UserTasteProfile.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i62.MediaSearchFilterOptionDto?>()) {
      return (data != null
              ? _i62.MediaSearchFilterOptionDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _i1.getType<_i63.MediaSearchFiltersDto?>()) {
      return (data != null ? _i63.MediaSearchFiltersDto.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i64.MediaSearchItemDto?>()) {
      return (data != null ? _i64.MediaSearchItemDto.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i65.MediaSearchPageDto?>()) {
      return (data != null ? _i65.MediaSearchPageDto.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i66.MediaSearchRequest?>()) {
      return (data != null ? _i66.MediaSearchRequest.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i67.AppApiException?>()) {
      return (data != null ? _i67.AppApiException.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i68.AppBootstrap?>()) {
      return (data != null ? _i68.AppBootstrap.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i69.CreateMediaCommentRequest?>()) {
      return (data != null
              ? _i69.CreateMediaCommentRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _i1.getType<_i70.CreateUserListRequest?>()) {
      return (data != null ? _i70.CreateUserListRequest.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i71.CurrentUserProfile?>()) {
      return (data != null ? _i71.CurrentUserProfile.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i72.DeleteUserListRequest?>()) {
      return (data != null ? _i72.DeleteUserListRequest.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i73.HomeFeedDto?>()) {
      return (data != null ? _i73.HomeFeedDto.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i74.HomeMediaCardDto?>()) {
      return (data != null ? _i74.HomeMediaCardDto.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i75.HomeSectionDto?>()) {
      return (data != null ? _i75.HomeSectionDto.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i76.MediaCommentItemDto?>()) {
      return (data != null ? _i76.MediaCommentItemDto.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i77.MediaCommentsPageDto?>()) {
      return (data != null ? _i77.MediaCommentsPageDto.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i78.MediaDetailDto?>()) {
      return (data != null ? _i78.MediaDetailDto.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i79.MediaExternalLinkDto?>()) {
      return (data != null ? _i79.MediaExternalLinkDto.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i80.RenameUserListRequest?>()) {
      return (data != null ? _i80.RenameUserListRequest.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i81.UpdateMediaCommentRequest?>()) {
      return (data != null
              ? _i81.UpdateMediaCommentRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _i1.getType<_i82.UserSettingsDto?>()) {
      return (data != null ? _i82.UserSettingsDto.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i83.CompleteProfileRequest?>()) {
      return (data != null ? _i83.CompleteProfileRequest.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i84.ProfileActivityStatsDto?>()) {
      return (data != null ? _i84.ProfileActivityStatsDto.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i85.ProfileMediaPageDto?>()) {
      return (data != null ? _i85.ProfileMediaPageDto.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i86.ProfileOverviewDto?>()) {
      return (data != null ? _i86.ProfileOverviewDto.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i87.UpdateUserPreferencesRequest?>()) {
      return (data != null
              ? _i87.UpdateUserPreferencesRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _i1.getType<_i88.UserPreferencesDto?>()) {
      return (data != null ? _i88.UserPreferencesDto.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i89.UserProfileExtra?>()) {
      return (data != null ? _i89.UserProfileExtra.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i90.UserSettings?>()) {
      return (data != null ? _i90.UserSettings.fromJson(data) : null) as T;
    }
    if (t == List<_i11.AiChatSourceDto>) {
      return (data as List)
              .map((e) => deserialize<_i11.AiChatSourceDto>(e))
              .toList()
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_i10.AiChatResultItemDto>) {
      return (data as List)
              .map((e) => deserialize<_i10.AiChatResultItemDto>(e))
              .toList()
          as T;
    }
    if (t == List<_i14.AiProviderFieldDescriptor>) {
      return (data as List)
              .map((e) => deserialize<_i14.AiProviderFieldDescriptor>(e))
              .toList()
          as T;
    }
    if (t == List<_i13.AiProviderDescriptor>) {
      return (data as List)
              .map((e) => deserialize<_i13.AiProviderDescriptor>(e))
              .toList()
          as T;
    }
    if (t == List<_i12.AiProviderConfigDto>) {
      return (data as List)
              .map((e) => deserialize<_i12.AiProviderConfigDto>(e))
              .toList()
          as T;
    }
    if (t == List<_i74.HomeMediaCardDto>) {
      return (data as List)
              .map((e) => deserialize<_i74.HomeMediaCardDto>(e))
              .toList()
          as T;
    }
    if (t == Map<String, String>) {
      return (data as Map).map(
            (k, v) => MapEntry(deserialize<String>(k), deserialize<String>(v)),
          )
          as T;
    }
    if (t == List<_i23.LibraryBucketDto>) {
      return (data as List)
              .map((e) => deserialize<_i23.LibraryBucketDto>(e))
              .toList()
          as T;
    }
    if (t == List<_i50.RecommendationAlgorithmOptionDto>) {
      return (data as List)
              .map((e) => deserialize<_i50.RecommendationAlgorithmOptionDto>(e))
              .toList()
          as T;
    }
    if (t == List<_i55.RecommendationFilterOptionDto>) {
      return (data as List)
              .map((e) => deserialize<_i55.RecommendationFilterOptionDto>(e))
              .toList()
          as T;
    }
    if (t == List<_i51.RecommendationCardDto>) {
      return (data as List)
              .map((e) => deserialize<_i51.RecommendationCardDto>(e))
              .toList()
          as T;
    }
    if (t == List<_i62.MediaSearchFilterOptionDto>) {
      return (data as List)
              .map((e) => deserialize<_i62.MediaSearchFilterOptionDto>(e))
              .toList()
          as T;
    }
    if (t == List<_i64.MediaSearchItemDto>) {
      return (data as List)
              .map((e) => deserialize<_i64.MediaSearchItemDto>(e))
              .toList()
          as T;
    }
    if (t == List<_i75.HomeSectionDto>) {
      return (data as List)
              .map((e) => deserialize<_i75.HomeSectionDto>(e))
              .toList()
          as T;
    }
    if (t == List<_i76.MediaCommentItemDto>) {
      return (data as List)
              .map((e) => deserialize<_i76.MediaCommentItemDto>(e))
              .toList()
          as T;
    }
    if (t == List<_i79.MediaExternalLinkDto>) {
      return (data as List)
              .map((e) => deserialize<_i79.MediaExternalLinkDto>(e))
              .toList()
          as T;
    }
    if (t == List<_i91.LibraryBucketDto>) {
      return (data as List)
              .map((e) => deserialize<_i91.LibraryBucketDto>(e))
              .toList()
          as T;
    }
    try {
      return _i3.Protocol().deserialize<T>(data, t);
    } on _i1.DeserializationTypeNotFoundException catch (_) {}
    try {
      return _i4.Protocol().deserialize<T>(data, t);
    } on _i1.DeserializationTypeNotFoundException catch (_) {}
    try {
      return _i5.Protocol().deserialize<T>(data, t);
    } on _i1.DeserializationTypeNotFoundException catch (_) {}
    try {
      return _i2.Protocol().deserialize<T>(data, t);
    } on _i1.DeserializationTypeNotFoundException catch (_) {}
    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _i6.AiProviderConfig => 'AiProviderConfig',
      _i7.AiChatBootstrapDto => 'AiChatBootstrapDto',
      _i8.AiChatRequest => 'AiChatRequest',
      _i9.AiChatResponse => 'AiChatResponse',
      _i10.AiChatResultItemDto => 'AiChatResultItemDto',
      _i11.AiChatSourceDto => 'AiChatSourceDto',
      _i12.AiProviderConfigDto => 'AiProviderConfigDto',
      _i13.AiProviderDescriptor => 'AiProviderDescriptor',
      _i14.AiProviderFieldDescriptor => 'AiProviderFieldDescriptor',
      _i15.AiProviderSettingsBundle => 'AiProviderSettingsBundle',
      _i16.AiSimilarMediaResponseDto => 'AiSimilarMediaResponseDto',
      _i17.DeleteAiProviderConfigRequest => 'DeleteAiProviderConfigRequest',
      _i18.SaveAiChatResultRequest => 'SaveAiChatResultRequest',
      _i19.SaveAiProviderConfigRequest => 'SaveAiProviderConfigRequest',
      _i20.TestAiProviderConfigRequest => 'TestAiProviderConfigRequest',
      _i21.TestAiProviderConfigResultDto => 'TestAiProviderConfigResultDto',
      _i22.AddMediaToListRequest => 'AddMediaToListRequest',
      _i23.LibraryBucketDto => 'LibraryBucketDto',
      _i24.LibraryMediaPageDto => 'LibraryMediaPageDto',
      _i25.LibraryOverviewDto => 'LibraryOverviewDto',
      _i26.MarkViewedRequest => 'MarkViewedRequest',
      _i27.RemoveMediaFromListRequest => 'RemoveMediaFromListRequest',
      _i28.SetMediaRatingRequest => 'SetMediaRatingRequest',
      _i29.SetMediaVisibilityRequest => 'SetMediaVisibilityRequest',
      _i30.ToggleFavoriteRequest => 'ToggleFavoriteRequest',
      _i31.ExternalProvider => 'ExternalProvider',
      _i32.ExternalProviderTranslation => 'ExternalProviderTranslation',
      _i33.Genre => 'Genre',
      _i34.GenreTranslation => 'GenreTranslation',
      _i35.MediaAlias => 'MediaAlias',
      _i36.MediaCountryPolicy => 'MediaCountryPolicy',
      _i37.MediaExternalLink => 'MediaExternalLink',
      _i38.MediaFrame => 'MediaFrame',
      _i39.MediaGenre => 'MediaGenre',
      _i40.MediaItem => 'MediaItem',
      _i41.MediaTranslation => 'MediaTranslation',
      _i42.MediaType => 'MediaType',
      _i43.MediaTypeTranslation => 'MediaTypeTranslation',
      _i44.Greeting => 'Greeting',
      _i45.MediaComment => 'MediaComment',
      _i46.MediaRating => 'MediaRating',
      _i47.UserList => 'UserList',
      _i48.UserListItem => 'UserListItem',
      _i49.UserMediaState => 'UserMediaState',
      _i50.RecommendationAlgorithmOptionDto =>
        'RecommendationAlgorithmOptionDto',
      _i51.RecommendationCardDto => 'RecommendationCardDto',
      _i52.RecommendationConfigDto => 'RecommendationConfigDto',
      _i53.RecommendationFeedDto => 'RecommendationFeedDto',
      _i54.RecommendationFeedRequest => 'RecommendationFeedRequest',
      _i55.RecommendationFilterOptionDto => 'RecommendationFilterOptionDto',
      _i56.RecommendationRateRequest => 'RecommendationRateRequest',
      _i57.RecommendationSwipeRequest => 'RecommendationSwipeRequest',
      _i58.MediaFeatureProfile => 'MediaFeatureProfile',
      _i59.RecommendationBatch => 'RecommendationBatch',
      _i60.UserRecommendation => 'UserRecommendation',
      _i61.UserTasteProfile => 'UserTasteProfile',
      _i62.MediaSearchFilterOptionDto => 'MediaSearchFilterOptionDto',
      _i63.MediaSearchFiltersDto => 'MediaSearchFiltersDto',
      _i64.MediaSearchItemDto => 'MediaSearchItemDto',
      _i65.MediaSearchPageDto => 'MediaSearchPageDto',
      _i66.MediaSearchRequest => 'MediaSearchRequest',
      _i67.AppApiException => 'AppApiException',
      _i68.AppBootstrap => 'AppBootstrap',
      _i69.CreateMediaCommentRequest => 'CreateMediaCommentRequest',
      _i70.CreateUserListRequest => 'CreateUserListRequest',
      _i71.CurrentUserProfile => 'CurrentUserProfile',
      _i72.DeleteUserListRequest => 'DeleteUserListRequest',
      _i73.HomeFeedDto => 'HomeFeedDto',
      _i74.HomeMediaCardDto => 'HomeMediaCardDto',
      _i75.HomeSectionDto => 'HomeSectionDto',
      _i76.MediaCommentItemDto => 'MediaCommentItemDto',
      _i77.MediaCommentsPageDto => 'MediaCommentsPageDto',
      _i78.MediaDetailDto => 'MediaDetailDto',
      _i79.MediaExternalLinkDto => 'MediaExternalLinkDto',
      _i80.RenameUserListRequest => 'RenameUserListRequest',
      _i81.UpdateMediaCommentRequest => 'UpdateMediaCommentRequest',
      _i82.UserSettingsDto => 'UserSettingsDto',
      _i83.CompleteProfileRequest => 'CompleteProfileRequest',
      _i84.ProfileActivityStatsDto => 'ProfileActivityStatsDto',
      _i85.ProfileMediaPageDto => 'ProfileMediaPageDto',
      _i86.ProfileOverviewDto => 'ProfileOverviewDto',
      _i87.UpdateUserPreferencesRequest => 'UpdateUserPreferencesRequest',
      _i88.UserPreferencesDto => 'UserPreferencesDto',
      _i89.UserProfileExtra => 'UserProfileExtra',
      _i90.UserSettings => 'UserSettings',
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
      case _i6.AiProviderConfig():
        return 'AiProviderConfig';
      case _i7.AiChatBootstrapDto():
        return 'AiChatBootstrapDto';
      case _i8.AiChatRequest():
        return 'AiChatRequest';
      case _i9.AiChatResponse():
        return 'AiChatResponse';
      case _i10.AiChatResultItemDto():
        return 'AiChatResultItemDto';
      case _i11.AiChatSourceDto():
        return 'AiChatSourceDto';
      case _i12.AiProviderConfigDto():
        return 'AiProviderConfigDto';
      case _i13.AiProviderDescriptor():
        return 'AiProviderDescriptor';
      case _i14.AiProviderFieldDescriptor():
        return 'AiProviderFieldDescriptor';
      case _i15.AiProviderSettingsBundle():
        return 'AiProviderSettingsBundle';
      case _i16.AiSimilarMediaResponseDto():
        return 'AiSimilarMediaResponseDto';
      case _i17.DeleteAiProviderConfigRequest():
        return 'DeleteAiProviderConfigRequest';
      case _i18.SaveAiChatResultRequest():
        return 'SaveAiChatResultRequest';
      case _i19.SaveAiProviderConfigRequest():
        return 'SaveAiProviderConfigRequest';
      case _i20.TestAiProviderConfigRequest():
        return 'TestAiProviderConfigRequest';
      case _i21.TestAiProviderConfigResultDto():
        return 'TestAiProviderConfigResultDto';
      case _i22.AddMediaToListRequest():
        return 'AddMediaToListRequest';
      case _i23.LibraryBucketDto():
        return 'LibraryBucketDto';
      case _i24.LibraryMediaPageDto():
        return 'LibraryMediaPageDto';
      case _i25.LibraryOverviewDto():
        return 'LibraryOverviewDto';
      case _i26.MarkViewedRequest():
        return 'MarkViewedRequest';
      case _i27.RemoveMediaFromListRequest():
        return 'RemoveMediaFromListRequest';
      case _i28.SetMediaRatingRequest():
        return 'SetMediaRatingRequest';
      case _i29.SetMediaVisibilityRequest():
        return 'SetMediaVisibilityRequest';
      case _i30.ToggleFavoriteRequest():
        return 'ToggleFavoriteRequest';
      case _i31.ExternalProvider():
        return 'ExternalProvider';
      case _i32.ExternalProviderTranslation():
        return 'ExternalProviderTranslation';
      case _i33.Genre():
        return 'Genre';
      case _i34.GenreTranslation():
        return 'GenreTranslation';
      case _i35.MediaAlias():
        return 'MediaAlias';
      case _i36.MediaCountryPolicy():
        return 'MediaCountryPolicy';
      case _i37.MediaExternalLink():
        return 'MediaExternalLink';
      case _i38.MediaFrame():
        return 'MediaFrame';
      case _i39.MediaGenre():
        return 'MediaGenre';
      case _i40.MediaItem():
        return 'MediaItem';
      case _i41.MediaTranslation():
        return 'MediaTranslation';
      case _i42.MediaType():
        return 'MediaType';
      case _i43.MediaTypeTranslation():
        return 'MediaTypeTranslation';
      case _i44.Greeting():
        return 'Greeting';
      case _i45.MediaComment():
        return 'MediaComment';
      case _i46.MediaRating():
        return 'MediaRating';
      case _i47.UserList():
        return 'UserList';
      case _i48.UserListItem():
        return 'UserListItem';
      case _i49.UserMediaState():
        return 'UserMediaState';
      case _i50.RecommendationAlgorithmOptionDto():
        return 'RecommendationAlgorithmOptionDto';
      case _i51.RecommendationCardDto():
        return 'RecommendationCardDto';
      case _i52.RecommendationConfigDto():
        return 'RecommendationConfigDto';
      case _i53.RecommendationFeedDto():
        return 'RecommendationFeedDto';
      case _i54.RecommendationFeedRequest():
        return 'RecommendationFeedRequest';
      case _i55.RecommendationFilterOptionDto():
        return 'RecommendationFilterOptionDto';
      case _i56.RecommendationRateRequest():
        return 'RecommendationRateRequest';
      case _i57.RecommendationSwipeRequest():
        return 'RecommendationSwipeRequest';
      case _i58.MediaFeatureProfile():
        return 'MediaFeatureProfile';
      case _i59.RecommendationBatch():
        return 'RecommendationBatch';
      case _i60.UserRecommendation():
        return 'UserRecommendation';
      case _i61.UserTasteProfile():
        return 'UserTasteProfile';
      case _i62.MediaSearchFilterOptionDto():
        return 'MediaSearchFilterOptionDto';
      case _i63.MediaSearchFiltersDto():
        return 'MediaSearchFiltersDto';
      case _i64.MediaSearchItemDto():
        return 'MediaSearchItemDto';
      case _i65.MediaSearchPageDto():
        return 'MediaSearchPageDto';
      case _i66.MediaSearchRequest():
        return 'MediaSearchRequest';
      case _i67.AppApiException():
        return 'AppApiException';
      case _i68.AppBootstrap():
        return 'AppBootstrap';
      case _i69.CreateMediaCommentRequest():
        return 'CreateMediaCommentRequest';
      case _i70.CreateUserListRequest():
        return 'CreateUserListRequest';
      case _i71.CurrentUserProfile():
        return 'CurrentUserProfile';
      case _i72.DeleteUserListRequest():
        return 'DeleteUserListRequest';
      case _i73.HomeFeedDto():
        return 'HomeFeedDto';
      case _i74.HomeMediaCardDto():
        return 'HomeMediaCardDto';
      case _i75.HomeSectionDto():
        return 'HomeSectionDto';
      case _i76.MediaCommentItemDto():
        return 'MediaCommentItemDto';
      case _i77.MediaCommentsPageDto():
        return 'MediaCommentsPageDto';
      case _i78.MediaDetailDto():
        return 'MediaDetailDto';
      case _i79.MediaExternalLinkDto():
        return 'MediaExternalLinkDto';
      case _i80.RenameUserListRequest():
        return 'RenameUserListRequest';
      case _i81.UpdateMediaCommentRequest():
        return 'UpdateMediaCommentRequest';
      case _i82.UserSettingsDto():
        return 'UserSettingsDto';
      case _i83.CompleteProfileRequest():
        return 'CompleteProfileRequest';
      case _i84.ProfileActivityStatsDto():
        return 'ProfileActivityStatsDto';
      case _i85.ProfileMediaPageDto():
        return 'ProfileMediaPageDto';
      case _i86.ProfileOverviewDto():
        return 'ProfileOverviewDto';
      case _i87.UpdateUserPreferencesRequest():
        return 'UpdateUserPreferencesRequest';
      case _i88.UserPreferencesDto():
        return 'UserPreferencesDto';
      case _i89.UserProfileExtra():
        return 'UserProfileExtra';
      case _i90.UserSettings():
        return 'UserSettings';
    }
    className = _i2.Protocol().getClassNameForObject(data);
    if (className != null) {
      return 'serverpod.$className';
    }
    className = _i3.Protocol().getClassNameForObject(data);
    if (className != null) {
      return 'serverpod_auth_idp.$className';
    }
    className = _i4.Protocol().getClassNameForObject(data);
    if (className != null) {
      return 'serverpod_admin.$className';
    }
    className = _i5.Protocol().getClassNameForObject(data);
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
    if (dataClassName == 'AiProviderConfig') {
      return deserialize<_i6.AiProviderConfig>(data['data']);
    }
    if (dataClassName == 'AiChatBootstrapDto') {
      return deserialize<_i7.AiChatBootstrapDto>(data['data']);
    }
    if (dataClassName == 'AiChatRequest') {
      return deserialize<_i8.AiChatRequest>(data['data']);
    }
    if (dataClassName == 'AiChatResponse') {
      return deserialize<_i9.AiChatResponse>(data['data']);
    }
    if (dataClassName == 'AiChatResultItemDto') {
      return deserialize<_i10.AiChatResultItemDto>(data['data']);
    }
    if (dataClassName == 'AiChatSourceDto') {
      return deserialize<_i11.AiChatSourceDto>(data['data']);
    }
    if (dataClassName == 'AiProviderConfigDto') {
      return deserialize<_i12.AiProviderConfigDto>(data['data']);
    }
    if (dataClassName == 'AiProviderDescriptor') {
      return deserialize<_i13.AiProviderDescriptor>(data['data']);
    }
    if (dataClassName == 'AiProviderFieldDescriptor') {
      return deserialize<_i14.AiProviderFieldDescriptor>(data['data']);
    }
    if (dataClassName == 'AiProviderSettingsBundle') {
      return deserialize<_i15.AiProviderSettingsBundle>(data['data']);
    }
    if (dataClassName == 'AiSimilarMediaResponseDto') {
      return deserialize<_i16.AiSimilarMediaResponseDto>(data['data']);
    }
    if (dataClassName == 'DeleteAiProviderConfigRequest') {
      return deserialize<_i17.DeleteAiProviderConfigRequest>(data['data']);
    }
    if (dataClassName == 'SaveAiChatResultRequest') {
      return deserialize<_i18.SaveAiChatResultRequest>(data['data']);
    }
    if (dataClassName == 'SaveAiProviderConfigRequest') {
      return deserialize<_i19.SaveAiProviderConfigRequest>(data['data']);
    }
    if (dataClassName == 'TestAiProviderConfigRequest') {
      return deserialize<_i20.TestAiProviderConfigRequest>(data['data']);
    }
    if (dataClassName == 'TestAiProviderConfigResultDto') {
      return deserialize<_i21.TestAiProviderConfigResultDto>(data['data']);
    }
    if (dataClassName == 'AddMediaToListRequest') {
      return deserialize<_i22.AddMediaToListRequest>(data['data']);
    }
    if (dataClassName == 'LibraryBucketDto') {
      return deserialize<_i23.LibraryBucketDto>(data['data']);
    }
    if (dataClassName == 'LibraryMediaPageDto') {
      return deserialize<_i24.LibraryMediaPageDto>(data['data']);
    }
    if (dataClassName == 'LibraryOverviewDto') {
      return deserialize<_i25.LibraryOverviewDto>(data['data']);
    }
    if (dataClassName == 'MarkViewedRequest') {
      return deserialize<_i26.MarkViewedRequest>(data['data']);
    }
    if (dataClassName == 'RemoveMediaFromListRequest') {
      return deserialize<_i27.RemoveMediaFromListRequest>(data['data']);
    }
    if (dataClassName == 'SetMediaRatingRequest') {
      return deserialize<_i28.SetMediaRatingRequest>(data['data']);
    }
    if (dataClassName == 'SetMediaVisibilityRequest') {
      return deserialize<_i29.SetMediaVisibilityRequest>(data['data']);
    }
    if (dataClassName == 'ToggleFavoriteRequest') {
      return deserialize<_i30.ToggleFavoriteRequest>(data['data']);
    }
    if (dataClassName == 'ExternalProvider') {
      return deserialize<_i31.ExternalProvider>(data['data']);
    }
    if (dataClassName == 'ExternalProviderTranslation') {
      return deserialize<_i32.ExternalProviderTranslation>(data['data']);
    }
    if (dataClassName == 'Genre') {
      return deserialize<_i33.Genre>(data['data']);
    }
    if (dataClassName == 'GenreTranslation') {
      return deserialize<_i34.GenreTranslation>(data['data']);
    }
    if (dataClassName == 'MediaAlias') {
      return deserialize<_i35.MediaAlias>(data['data']);
    }
    if (dataClassName == 'MediaCountryPolicy') {
      return deserialize<_i36.MediaCountryPolicy>(data['data']);
    }
    if (dataClassName == 'MediaExternalLink') {
      return deserialize<_i37.MediaExternalLink>(data['data']);
    }
    if (dataClassName == 'MediaFrame') {
      return deserialize<_i38.MediaFrame>(data['data']);
    }
    if (dataClassName == 'MediaGenre') {
      return deserialize<_i39.MediaGenre>(data['data']);
    }
    if (dataClassName == 'MediaItem') {
      return deserialize<_i40.MediaItem>(data['data']);
    }
    if (dataClassName == 'MediaTranslation') {
      return deserialize<_i41.MediaTranslation>(data['data']);
    }
    if (dataClassName == 'MediaType') {
      return deserialize<_i42.MediaType>(data['data']);
    }
    if (dataClassName == 'MediaTypeTranslation') {
      return deserialize<_i43.MediaTypeTranslation>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_i44.Greeting>(data['data']);
    }
    if (dataClassName == 'MediaComment') {
      return deserialize<_i45.MediaComment>(data['data']);
    }
    if (dataClassName == 'MediaRating') {
      return deserialize<_i46.MediaRating>(data['data']);
    }
    if (dataClassName == 'UserList') {
      return deserialize<_i47.UserList>(data['data']);
    }
    if (dataClassName == 'UserListItem') {
      return deserialize<_i48.UserListItem>(data['data']);
    }
    if (dataClassName == 'UserMediaState') {
      return deserialize<_i49.UserMediaState>(data['data']);
    }
    if (dataClassName == 'RecommendationAlgorithmOptionDto') {
      return deserialize<_i50.RecommendationAlgorithmOptionDto>(data['data']);
    }
    if (dataClassName == 'RecommendationCardDto') {
      return deserialize<_i51.RecommendationCardDto>(data['data']);
    }
    if (dataClassName == 'RecommendationConfigDto') {
      return deserialize<_i52.RecommendationConfigDto>(data['data']);
    }
    if (dataClassName == 'RecommendationFeedDto') {
      return deserialize<_i53.RecommendationFeedDto>(data['data']);
    }
    if (dataClassName == 'RecommendationFeedRequest') {
      return deserialize<_i54.RecommendationFeedRequest>(data['data']);
    }
    if (dataClassName == 'RecommendationFilterOptionDto') {
      return deserialize<_i55.RecommendationFilterOptionDto>(data['data']);
    }
    if (dataClassName == 'RecommendationRateRequest') {
      return deserialize<_i56.RecommendationRateRequest>(data['data']);
    }
    if (dataClassName == 'RecommendationSwipeRequest') {
      return deserialize<_i57.RecommendationSwipeRequest>(data['data']);
    }
    if (dataClassName == 'MediaFeatureProfile') {
      return deserialize<_i58.MediaFeatureProfile>(data['data']);
    }
    if (dataClassName == 'RecommendationBatch') {
      return deserialize<_i59.RecommendationBatch>(data['data']);
    }
    if (dataClassName == 'UserRecommendation') {
      return deserialize<_i60.UserRecommendation>(data['data']);
    }
    if (dataClassName == 'UserTasteProfile') {
      return deserialize<_i61.UserTasteProfile>(data['data']);
    }
    if (dataClassName == 'MediaSearchFilterOptionDto') {
      return deserialize<_i62.MediaSearchFilterOptionDto>(data['data']);
    }
    if (dataClassName == 'MediaSearchFiltersDto') {
      return deserialize<_i63.MediaSearchFiltersDto>(data['data']);
    }
    if (dataClassName == 'MediaSearchItemDto') {
      return deserialize<_i64.MediaSearchItemDto>(data['data']);
    }
    if (dataClassName == 'MediaSearchPageDto') {
      return deserialize<_i65.MediaSearchPageDto>(data['data']);
    }
    if (dataClassName == 'MediaSearchRequest') {
      return deserialize<_i66.MediaSearchRequest>(data['data']);
    }
    if (dataClassName == 'AppApiException') {
      return deserialize<_i67.AppApiException>(data['data']);
    }
    if (dataClassName == 'AppBootstrap') {
      return deserialize<_i68.AppBootstrap>(data['data']);
    }
    if (dataClassName == 'CreateMediaCommentRequest') {
      return deserialize<_i69.CreateMediaCommentRequest>(data['data']);
    }
    if (dataClassName == 'CreateUserListRequest') {
      return deserialize<_i70.CreateUserListRequest>(data['data']);
    }
    if (dataClassName == 'CurrentUserProfile') {
      return deserialize<_i71.CurrentUserProfile>(data['data']);
    }
    if (dataClassName == 'DeleteUserListRequest') {
      return deserialize<_i72.DeleteUserListRequest>(data['data']);
    }
    if (dataClassName == 'HomeFeedDto') {
      return deserialize<_i73.HomeFeedDto>(data['data']);
    }
    if (dataClassName == 'HomeMediaCardDto') {
      return deserialize<_i74.HomeMediaCardDto>(data['data']);
    }
    if (dataClassName == 'HomeSectionDto') {
      return deserialize<_i75.HomeSectionDto>(data['data']);
    }
    if (dataClassName == 'MediaCommentItemDto') {
      return deserialize<_i76.MediaCommentItemDto>(data['data']);
    }
    if (dataClassName == 'MediaCommentsPageDto') {
      return deserialize<_i77.MediaCommentsPageDto>(data['data']);
    }
    if (dataClassName == 'MediaDetailDto') {
      return deserialize<_i78.MediaDetailDto>(data['data']);
    }
    if (dataClassName == 'MediaExternalLinkDto') {
      return deserialize<_i79.MediaExternalLinkDto>(data['data']);
    }
    if (dataClassName == 'RenameUserListRequest') {
      return deserialize<_i80.RenameUserListRequest>(data['data']);
    }
    if (dataClassName == 'UpdateMediaCommentRequest') {
      return deserialize<_i81.UpdateMediaCommentRequest>(data['data']);
    }
    if (dataClassName == 'UserSettingsDto') {
      return deserialize<_i82.UserSettingsDto>(data['data']);
    }
    if (dataClassName == 'CompleteProfileRequest') {
      return deserialize<_i83.CompleteProfileRequest>(data['data']);
    }
    if (dataClassName == 'ProfileActivityStatsDto') {
      return deserialize<_i84.ProfileActivityStatsDto>(data['data']);
    }
    if (dataClassName == 'ProfileMediaPageDto') {
      return deserialize<_i85.ProfileMediaPageDto>(data['data']);
    }
    if (dataClassName == 'ProfileOverviewDto') {
      return deserialize<_i86.ProfileOverviewDto>(data['data']);
    }
    if (dataClassName == 'UpdateUserPreferencesRequest') {
      return deserialize<_i87.UpdateUserPreferencesRequest>(data['data']);
    }
    if (dataClassName == 'UserPreferencesDto') {
      return deserialize<_i88.UserPreferencesDto>(data['data']);
    }
    if (dataClassName == 'UserProfileExtra') {
      return deserialize<_i89.UserProfileExtra>(data['data']);
    }
    if (dataClassName == 'UserSettings') {
      return deserialize<_i90.UserSettings>(data['data']);
    }
    if (dataClassName.startsWith('serverpod.')) {
      data['className'] = dataClassName.substring(10);
      return _i2.Protocol().deserializeByClassName(data);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      data['className'] = dataClassName.substring(19);
      return _i3.Protocol().deserializeByClassName(data);
    }
    if (dataClassName.startsWith('serverpod_admin.')) {
      data['className'] = dataClassName.substring(16);
      return _i4.Protocol().deserializeByClassName(data);
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      data['className'] = dataClassName.substring(20);
      return _i5.Protocol().deserializeByClassName(data);
    }
    return super.deserializeByClassName(data);
  }

  @override
  _i1.Table? getTableForType(Type t) {
    {
      var table = _i3.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _i4.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _i5.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _i2.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _i6.AiProviderConfig:
        return _i6.AiProviderConfig.t;
      case _i31.ExternalProvider:
        return _i31.ExternalProvider.t;
      case _i32.ExternalProviderTranslation:
        return _i32.ExternalProviderTranslation.t;
      case _i33.Genre:
        return _i33.Genre.t;
      case _i34.GenreTranslation:
        return _i34.GenreTranslation.t;
      case _i35.MediaAlias:
        return _i35.MediaAlias.t;
      case _i36.MediaCountryPolicy:
        return _i36.MediaCountryPolicy.t;
      case _i37.MediaExternalLink:
        return _i37.MediaExternalLink.t;
      case _i38.MediaFrame:
        return _i38.MediaFrame.t;
      case _i39.MediaGenre:
        return _i39.MediaGenre.t;
      case _i40.MediaItem:
        return _i40.MediaItem.t;
      case _i41.MediaTranslation:
        return _i41.MediaTranslation.t;
      case _i42.MediaType:
        return _i42.MediaType.t;
      case _i43.MediaTypeTranslation:
        return _i43.MediaTypeTranslation.t;
      case _i45.MediaComment:
        return _i45.MediaComment.t;
      case _i46.MediaRating:
        return _i46.MediaRating.t;
      case _i47.UserList:
        return _i47.UserList.t;
      case _i48.UserListItem:
        return _i48.UserListItem.t;
      case _i49.UserMediaState:
        return _i49.UserMediaState.t;
      case _i58.MediaFeatureProfile:
        return _i58.MediaFeatureProfile.t;
      case _i59.RecommendationBatch:
        return _i59.RecommendationBatch.t;
      case _i60.UserRecommendation:
        return _i60.UserRecommendation.t;
      case _i61.UserTasteProfile:
        return _i61.UserTasteProfile.t;
      case _i89.UserProfileExtra:
        return _i89.UserProfileExtra.t;
      case _i90.UserSettings:
        return _i90.UserSettings.t;
    }
    return null;
  }

  @override
  List<_i2.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  String getModuleName() => 'view_media_mix';
}
