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
import 'catalog/dto/add_media_to_list_request.dart' as _i6;
import 'catalog/dto/library_bucket_dto.dart' as _i7;
import 'catalog/dto/library_media_page_dto.dart' as _i8;
import 'catalog/dto/library_overview_dto.dart' as _i9;
import 'catalog/dto/mark_viewed_request.dart' as _i10;
import 'catalog/dto/remove_media_from_list_request.dart' as _i11;
import 'catalog/dto/set_media_rating_request.dart' as _i12;
import 'catalog/dto/set_media_visibility_request.dart' as _i13;
import 'catalog/dto/toggle_favorite_request.dart' as _i14;
import 'catalog/external_provider.dart' as _i15;
import 'catalog/external_provider_translation.dart' as _i16;
import 'catalog/genre.dart' as _i17;
import 'catalog/genre_translation.dart' as _i18;
import 'catalog/media_alias.dart' as _i19;
import 'catalog/media_country_policy.dart' as _i20;
import 'catalog/media_external_link.dart' as _i21;
import 'catalog/media_frame.dart' as _i22;
import 'catalog/media_genre.dart' as _i23;
import 'catalog/media_item.dart' as _i24;
import 'catalog/media_translation.dart' as _i25;
import 'catalog/media_type.dart' as _i26;
import 'catalog/media_type_translation.dart' as _i27;
import 'greeting.dart' as _i28;
import 'interaction/media_comment.dart' as _i29;
import 'interaction/media_rating.dart' as _i30;
import 'interaction/user_list.dart' as _i31;
import 'interaction/user_list_item.dart' as _i32;
import 'interaction/user_media_state.dart' as _i33;
import 'recommendation/media_feature_profile.dart' as _i34;
import 'recommendation/recommendation_batch.dart' as _i35;
import 'recommendation/user_recommendation.dart' as _i36;
import 'recommendation/user_taste_profile.dart' as _i37;
import 'search/media_search_filter_option_dto.dart' as _i38;
import 'search/media_search_filters_dto.dart' as _i39;
import 'search/media_search_item_dto.dart' as _i40;
import 'search/media_search_page_dto.dart' as _i41;
import 'search/media_search_request.dart' as _i42;
import 'shared/app_api_exception.dart' as _i43;
import 'shared/app_bootstrap.dart' as _i44;
import 'shared/create_media_comment_request.dart' as _i45;
import 'shared/create_user_list_request.dart' as _i46;
import 'shared/current_user_profile.dart' as _i47;
import 'shared/delete_user_list_request.dart' as _i48;
import 'shared/home_feed_dto.dart' as _i49;
import 'shared/home_media_card_dto.dart' as _i50;
import 'shared/home_section_dto.dart' as _i51;
import 'shared/media_comment_item_dto.dart' as _i52;
import 'shared/media_comments_page_dto.dart' as _i53;
import 'shared/media_detail_dto.dart' as _i54;
import 'shared/media_external_link_dto.dart' as _i55;
import 'shared/rename_user_list_request.dart' as _i56;
import 'shared/update_media_comment_request.dart' as _i57;
import 'shared/user_settings_dto.dart' as _i58;
import 'user_profile/complete_profile_request.dart' as _i59;
import 'user_profile/user_profile_extra.dart' as _i60;
import 'user_profile/user_settings.dart' as _i61;
import 'package:view_media_mix_server/src/generated/catalog/dto/library_bucket_dto.dart'
    as _i62;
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
export 'user_profile/user_profile_extra.dart';
export 'user_profile/user_settings.dart';

class Protocol extends _i1.SerializationManagerServer {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  static final List<_i2.TableDefinition> targetTableDefinitions = [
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

    if (t == _i6.AddMediaToListRequest) {
      return _i6.AddMediaToListRequest.fromJson(data) as T;
    }
    if (t == _i7.LibraryBucketDto) {
      return _i7.LibraryBucketDto.fromJson(data) as T;
    }
    if (t == _i8.LibraryMediaPageDto) {
      return _i8.LibraryMediaPageDto.fromJson(data) as T;
    }
    if (t == _i9.LibraryOverviewDto) {
      return _i9.LibraryOverviewDto.fromJson(data) as T;
    }
    if (t == _i10.MarkViewedRequest) {
      return _i10.MarkViewedRequest.fromJson(data) as T;
    }
    if (t == _i11.RemoveMediaFromListRequest) {
      return _i11.RemoveMediaFromListRequest.fromJson(data) as T;
    }
    if (t == _i12.SetMediaRatingRequest) {
      return _i12.SetMediaRatingRequest.fromJson(data) as T;
    }
    if (t == _i13.SetMediaVisibilityRequest) {
      return _i13.SetMediaVisibilityRequest.fromJson(data) as T;
    }
    if (t == _i14.ToggleFavoriteRequest) {
      return _i14.ToggleFavoriteRequest.fromJson(data) as T;
    }
    if (t == _i15.ExternalProvider) {
      return _i15.ExternalProvider.fromJson(data) as T;
    }
    if (t == _i16.ExternalProviderTranslation) {
      return _i16.ExternalProviderTranslation.fromJson(data) as T;
    }
    if (t == _i17.Genre) {
      return _i17.Genre.fromJson(data) as T;
    }
    if (t == _i18.GenreTranslation) {
      return _i18.GenreTranslation.fromJson(data) as T;
    }
    if (t == _i19.MediaAlias) {
      return _i19.MediaAlias.fromJson(data) as T;
    }
    if (t == _i20.MediaCountryPolicy) {
      return _i20.MediaCountryPolicy.fromJson(data) as T;
    }
    if (t == _i21.MediaExternalLink) {
      return _i21.MediaExternalLink.fromJson(data) as T;
    }
    if (t == _i22.MediaFrame) {
      return _i22.MediaFrame.fromJson(data) as T;
    }
    if (t == _i23.MediaGenre) {
      return _i23.MediaGenre.fromJson(data) as T;
    }
    if (t == _i24.MediaItem) {
      return _i24.MediaItem.fromJson(data) as T;
    }
    if (t == _i25.MediaTranslation) {
      return _i25.MediaTranslation.fromJson(data) as T;
    }
    if (t == _i26.MediaType) {
      return _i26.MediaType.fromJson(data) as T;
    }
    if (t == _i27.MediaTypeTranslation) {
      return _i27.MediaTypeTranslation.fromJson(data) as T;
    }
    if (t == _i28.Greeting) {
      return _i28.Greeting.fromJson(data) as T;
    }
    if (t == _i29.MediaComment) {
      return _i29.MediaComment.fromJson(data) as T;
    }
    if (t == _i30.MediaRating) {
      return _i30.MediaRating.fromJson(data) as T;
    }
    if (t == _i31.UserList) {
      return _i31.UserList.fromJson(data) as T;
    }
    if (t == _i32.UserListItem) {
      return _i32.UserListItem.fromJson(data) as T;
    }
    if (t == _i33.UserMediaState) {
      return _i33.UserMediaState.fromJson(data) as T;
    }
    if (t == _i34.MediaFeatureProfile) {
      return _i34.MediaFeatureProfile.fromJson(data) as T;
    }
    if (t == _i35.RecommendationBatch) {
      return _i35.RecommendationBatch.fromJson(data) as T;
    }
    if (t == _i36.UserRecommendation) {
      return _i36.UserRecommendation.fromJson(data) as T;
    }
    if (t == _i37.UserTasteProfile) {
      return _i37.UserTasteProfile.fromJson(data) as T;
    }
    if (t == _i38.MediaSearchFilterOptionDto) {
      return _i38.MediaSearchFilterOptionDto.fromJson(data) as T;
    }
    if (t == _i39.MediaSearchFiltersDto) {
      return _i39.MediaSearchFiltersDto.fromJson(data) as T;
    }
    if (t == _i40.MediaSearchItemDto) {
      return _i40.MediaSearchItemDto.fromJson(data) as T;
    }
    if (t == _i41.MediaSearchPageDto) {
      return _i41.MediaSearchPageDto.fromJson(data) as T;
    }
    if (t == _i42.MediaSearchRequest) {
      return _i42.MediaSearchRequest.fromJson(data) as T;
    }
    if (t == _i43.AppApiException) {
      return _i43.AppApiException.fromJson(data) as T;
    }
    if (t == _i44.AppBootstrap) {
      return _i44.AppBootstrap.fromJson(data) as T;
    }
    if (t == _i45.CreateMediaCommentRequest) {
      return _i45.CreateMediaCommentRequest.fromJson(data) as T;
    }
    if (t == _i46.CreateUserListRequest) {
      return _i46.CreateUserListRequest.fromJson(data) as T;
    }
    if (t == _i47.CurrentUserProfile) {
      return _i47.CurrentUserProfile.fromJson(data) as T;
    }
    if (t == _i48.DeleteUserListRequest) {
      return _i48.DeleteUserListRequest.fromJson(data) as T;
    }
    if (t == _i49.HomeFeedDto) {
      return _i49.HomeFeedDto.fromJson(data) as T;
    }
    if (t == _i50.HomeMediaCardDto) {
      return _i50.HomeMediaCardDto.fromJson(data) as T;
    }
    if (t == _i51.HomeSectionDto) {
      return _i51.HomeSectionDto.fromJson(data) as T;
    }
    if (t == _i52.MediaCommentItemDto) {
      return _i52.MediaCommentItemDto.fromJson(data) as T;
    }
    if (t == _i53.MediaCommentsPageDto) {
      return _i53.MediaCommentsPageDto.fromJson(data) as T;
    }
    if (t == _i54.MediaDetailDto) {
      return _i54.MediaDetailDto.fromJson(data) as T;
    }
    if (t == _i55.MediaExternalLinkDto) {
      return _i55.MediaExternalLinkDto.fromJson(data) as T;
    }
    if (t == _i56.RenameUserListRequest) {
      return _i56.RenameUserListRequest.fromJson(data) as T;
    }
    if (t == _i57.UpdateMediaCommentRequest) {
      return _i57.UpdateMediaCommentRequest.fromJson(data) as T;
    }
    if (t == _i58.UserSettingsDto) {
      return _i58.UserSettingsDto.fromJson(data) as T;
    }
    if (t == _i59.CompleteProfileRequest) {
      return _i59.CompleteProfileRequest.fromJson(data) as T;
    }
    if (t == _i60.UserProfileExtra) {
      return _i60.UserProfileExtra.fromJson(data) as T;
    }
    if (t == _i61.UserSettings) {
      return _i61.UserSettings.fromJson(data) as T;
    }
    if (t == _i1.getType<_i6.AddMediaToListRequest?>()) {
      return (data != null ? _i6.AddMediaToListRequest.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i7.LibraryBucketDto?>()) {
      return (data != null ? _i7.LibraryBucketDto.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i8.LibraryMediaPageDto?>()) {
      return (data != null ? _i8.LibraryMediaPageDto.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i9.LibraryOverviewDto?>()) {
      return (data != null ? _i9.LibraryOverviewDto.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i10.MarkViewedRequest?>()) {
      return (data != null ? _i10.MarkViewedRequest.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i11.RemoveMediaFromListRequest?>()) {
      return (data != null
              ? _i11.RemoveMediaFromListRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _i1.getType<_i12.SetMediaRatingRequest?>()) {
      return (data != null ? _i12.SetMediaRatingRequest.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i13.SetMediaVisibilityRequest?>()) {
      return (data != null
              ? _i13.SetMediaVisibilityRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _i1.getType<_i14.ToggleFavoriteRequest?>()) {
      return (data != null ? _i14.ToggleFavoriteRequest.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i15.ExternalProvider?>()) {
      return (data != null ? _i15.ExternalProvider.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i16.ExternalProviderTranslation?>()) {
      return (data != null
              ? _i16.ExternalProviderTranslation.fromJson(data)
              : null)
          as T;
    }
    if (t == _i1.getType<_i17.Genre?>()) {
      return (data != null ? _i17.Genre.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i18.GenreTranslation?>()) {
      return (data != null ? _i18.GenreTranslation.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i19.MediaAlias?>()) {
      return (data != null ? _i19.MediaAlias.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i20.MediaCountryPolicy?>()) {
      return (data != null ? _i20.MediaCountryPolicy.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i21.MediaExternalLink?>()) {
      return (data != null ? _i21.MediaExternalLink.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i22.MediaFrame?>()) {
      return (data != null ? _i22.MediaFrame.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i23.MediaGenre?>()) {
      return (data != null ? _i23.MediaGenre.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i24.MediaItem?>()) {
      return (data != null ? _i24.MediaItem.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i25.MediaTranslation?>()) {
      return (data != null ? _i25.MediaTranslation.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i26.MediaType?>()) {
      return (data != null ? _i26.MediaType.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i27.MediaTypeTranslation?>()) {
      return (data != null ? _i27.MediaTypeTranslation.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i28.Greeting?>()) {
      return (data != null ? _i28.Greeting.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i29.MediaComment?>()) {
      return (data != null ? _i29.MediaComment.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i30.MediaRating?>()) {
      return (data != null ? _i30.MediaRating.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i31.UserList?>()) {
      return (data != null ? _i31.UserList.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i32.UserListItem?>()) {
      return (data != null ? _i32.UserListItem.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i33.UserMediaState?>()) {
      return (data != null ? _i33.UserMediaState.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i34.MediaFeatureProfile?>()) {
      return (data != null ? _i34.MediaFeatureProfile.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i35.RecommendationBatch?>()) {
      return (data != null ? _i35.RecommendationBatch.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i36.UserRecommendation?>()) {
      return (data != null ? _i36.UserRecommendation.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i37.UserTasteProfile?>()) {
      return (data != null ? _i37.UserTasteProfile.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i38.MediaSearchFilterOptionDto?>()) {
      return (data != null
              ? _i38.MediaSearchFilterOptionDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _i1.getType<_i39.MediaSearchFiltersDto?>()) {
      return (data != null ? _i39.MediaSearchFiltersDto.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i40.MediaSearchItemDto?>()) {
      return (data != null ? _i40.MediaSearchItemDto.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i41.MediaSearchPageDto?>()) {
      return (data != null ? _i41.MediaSearchPageDto.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i42.MediaSearchRequest?>()) {
      return (data != null ? _i42.MediaSearchRequest.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i43.AppApiException?>()) {
      return (data != null ? _i43.AppApiException.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i44.AppBootstrap?>()) {
      return (data != null ? _i44.AppBootstrap.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i45.CreateMediaCommentRequest?>()) {
      return (data != null
              ? _i45.CreateMediaCommentRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _i1.getType<_i46.CreateUserListRequest?>()) {
      return (data != null ? _i46.CreateUserListRequest.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i47.CurrentUserProfile?>()) {
      return (data != null ? _i47.CurrentUserProfile.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i48.DeleteUserListRequest?>()) {
      return (data != null ? _i48.DeleteUserListRequest.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i49.HomeFeedDto?>()) {
      return (data != null ? _i49.HomeFeedDto.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i50.HomeMediaCardDto?>()) {
      return (data != null ? _i50.HomeMediaCardDto.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i51.HomeSectionDto?>()) {
      return (data != null ? _i51.HomeSectionDto.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i52.MediaCommentItemDto?>()) {
      return (data != null ? _i52.MediaCommentItemDto.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i53.MediaCommentsPageDto?>()) {
      return (data != null ? _i53.MediaCommentsPageDto.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i54.MediaDetailDto?>()) {
      return (data != null ? _i54.MediaDetailDto.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i55.MediaExternalLinkDto?>()) {
      return (data != null ? _i55.MediaExternalLinkDto.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i56.RenameUserListRequest?>()) {
      return (data != null ? _i56.RenameUserListRequest.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i57.UpdateMediaCommentRequest?>()) {
      return (data != null
              ? _i57.UpdateMediaCommentRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _i1.getType<_i58.UserSettingsDto?>()) {
      return (data != null ? _i58.UserSettingsDto.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i59.CompleteProfileRequest?>()) {
      return (data != null ? _i59.CompleteProfileRequest.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i60.UserProfileExtra?>()) {
      return (data != null ? _i60.UserProfileExtra.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i61.UserSettings?>()) {
      return (data != null ? _i61.UserSettings.fromJson(data) : null) as T;
    }
    if (t == List<_i50.HomeMediaCardDto>) {
      return (data as List)
              .map((e) => deserialize<_i50.HomeMediaCardDto>(e))
              .toList()
          as T;
    }
    if (t == List<_i7.LibraryBucketDto>) {
      return (data as List)
              .map((e) => deserialize<_i7.LibraryBucketDto>(e))
              .toList()
          as T;
    }
    if (t == List<_i38.MediaSearchFilterOptionDto>) {
      return (data as List)
              .map((e) => deserialize<_i38.MediaSearchFilterOptionDto>(e))
              .toList()
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_i40.MediaSearchItemDto>) {
      return (data as List)
              .map((e) => deserialize<_i40.MediaSearchItemDto>(e))
              .toList()
          as T;
    }
    if (t == List<_i51.HomeSectionDto>) {
      return (data as List)
              .map((e) => deserialize<_i51.HomeSectionDto>(e))
              .toList()
          as T;
    }
    if (t == List<_i52.MediaCommentItemDto>) {
      return (data as List)
              .map((e) => deserialize<_i52.MediaCommentItemDto>(e))
              .toList()
          as T;
    }
    if (t == List<_i55.MediaExternalLinkDto>) {
      return (data as List)
              .map((e) => deserialize<_i55.MediaExternalLinkDto>(e))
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
      _i6.AddMediaToListRequest => 'AddMediaToListRequest',
      _i7.LibraryBucketDto => 'LibraryBucketDto',
      _i8.LibraryMediaPageDto => 'LibraryMediaPageDto',
      _i9.LibraryOverviewDto => 'LibraryOverviewDto',
      _i10.MarkViewedRequest => 'MarkViewedRequest',
      _i11.RemoveMediaFromListRequest => 'RemoveMediaFromListRequest',
      _i12.SetMediaRatingRequest => 'SetMediaRatingRequest',
      _i13.SetMediaVisibilityRequest => 'SetMediaVisibilityRequest',
      _i14.ToggleFavoriteRequest => 'ToggleFavoriteRequest',
      _i15.ExternalProvider => 'ExternalProvider',
      _i16.ExternalProviderTranslation => 'ExternalProviderTranslation',
      _i17.Genre => 'Genre',
      _i18.GenreTranslation => 'GenreTranslation',
      _i19.MediaAlias => 'MediaAlias',
      _i20.MediaCountryPolicy => 'MediaCountryPolicy',
      _i21.MediaExternalLink => 'MediaExternalLink',
      _i22.MediaFrame => 'MediaFrame',
      _i23.MediaGenre => 'MediaGenre',
      _i24.MediaItem => 'MediaItem',
      _i25.MediaTranslation => 'MediaTranslation',
      _i26.MediaType => 'MediaType',
      _i27.MediaTypeTranslation => 'MediaTypeTranslation',
      _i28.Greeting => 'Greeting',
      _i29.MediaComment => 'MediaComment',
      _i30.MediaRating => 'MediaRating',
      _i31.UserList => 'UserList',
      _i32.UserListItem => 'UserListItem',
      _i33.UserMediaState => 'UserMediaState',
      _i34.MediaFeatureProfile => 'MediaFeatureProfile',
      _i35.RecommendationBatch => 'RecommendationBatch',
      _i36.UserRecommendation => 'UserRecommendation',
      _i37.UserTasteProfile => 'UserTasteProfile',
      _i38.MediaSearchFilterOptionDto => 'MediaSearchFilterOptionDto',
      _i39.MediaSearchFiltersDto => 'MediaSearchFiltersDto',
      _i40.MediaSearchItemDto => 'MediaSearchItemDto',
      _i41.MediaSearchPageDto => 'MediaSearchPageDto',
      _i42.MediaSearchRequest => 'MediaSearchRequest',
      _i43.AppApiException => 'AppApiException',
      _i44.AppBootstrap => 'AppBootstrap',
      _i45.CreateMediaCommentRequest => 'CreateMediaCommentRequest',
      _i46.CreateUserListRequest => 'CreateUserListRequest',
      _i47.CurrentUserProfile => 'CurrentUserProfile',
      _i48.DeleteUserListRequest => 'DeleteUserListRequest',
      _i49.HomeFeedDto => 'HomeFeedDto',
      _i50.HomeMediaCardDto => 'HomeMediaCardDto',
      _i51.HomeSectionDto => 'HomeSectionDto',
      _i52.MediaCommentItemDto => 'MediaCommentItemDto',
      _i53.MediaCommentsPageDto => 'MediaCommentsPageDto',
      _i54.MediaDetailDto => 'MediaDetailDto',
      _i55.MediaExternalLinkDto => 'MediaExternalLinkDto',
      _i56.RenameUserListRequest => 'RenameUserListRequest',
      _i57.UpdateMediaCommentRequest => 'UpdateMediaCommentRequest',
      _i58.UserSettingsDto => 'UserSettingsDto',
      _i59.CompleteProfileRequest => 'CompleteProfileRequest',
      _i60.UserProfileExtra => 'UserProfileExtra',
      _i61.UserSettings => 'UserSettings',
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
      case _i6.AddMediaToListRequest():
        return 'AddMediaToListRequest';
      case _i7.LibraryBucketDto():
        return 'LibraryBucketDto';
      case _i8.LibraryMediaPageDto():
        return 'LibraryMediaPageDto';
      case _i9.LibraryOverviewDto():
        return 'LibraryOverviewDto';
      case _i10.MarkViewedRequest():
        return 'MarkViewedRequest';
      case _i11.RemoveMediaFromListRequest():
        return 'RemoveMediaFromListRequest';
      case _i12.SetMediaRatingRequest():
        return 'SetMediaRatingRequest';
      case _i13.SetMediaVisibilityRequest():
        return 'SetMediaVisibilityRequest';
      case _i14.ToggleFavoriteRequest():
        return 'ToggleFavoriteRequest';
      case _i15.ExternalProvider():
        return 'ExternalProvider';
      case _i16.ExternalProviderTranslation():
        return 'ExternalProviderTranslation';
      case _i17.Genre():
        return 'Genre';
      case _i18.GenreTranslation():
        return 'GenreTranslation';
      case _i19.MediaAlias():
        return 'MediaAlias';
      case _i20.MediaCountryPolicy():
        return 'MediaCountryPolicy';
      case _i21.MediaExternalLink():
        return 'MediaExternalLink';
      case _i22.MediaFrame():
        return 'MediaFrame';
      case _i23.MediaGenre():
        return 'MediaGenre';
      case _i24.MediaItem():
        return 'MediaItem';
      case _i25.MediaTranslation():
        return 'MediaTranslation';
      case _i26.MediaType():
        return 'MediaType';
      case _i27.MediaTypeTranslation():
        return 'MediaTypeTranslation';
      case _i28.Greeting():
        return 'Greeting';
      case _i29.MediaComment():
        return 'MediaComment';
      case _i30.MediaRating():
        return 'MediaRating';
      case _i31.UserList():
        return 'UserList';
      case _i32.UserListItem():
        return 'UserListItem';
      case _i33.UserMediaState():
        return 'UserMediaState';
      case _i34.MediaFeatureProfile():
        return 'MediaFeatureProfile';
      case _i35.RecommendationBatch():
        return 'RecommendationBatch';
      case _i36.UserRecommendation():
        return 'UserRecommendation';
      case _i37.UserTasteProfile():
        return 'UserTasteProfile';
      case _i38.MediaSearchFilterOptionDto():
        return 'MediaSearchFilterOptionDto';
      case _i39.MediaSearchFiltersDto():
        return 'MediaSearchFiltersDto';
      case _i40.MediaSearchItemDto():
        return 'MediaSearchItemDto';
      case _i41.MediaSearchPageDto():
        return 'MediaSearchPageDto';
      case _i42.MediaSearchRequest():
        return 'MediaSearchRequest';
      case _i43.AppApiException():
        return 'AppApiException';
      case _i44.AppBootstrap():
        return 'AppBootstrap';
      case _i45.CreateMediaCommentRequest():
        return 'CreateMediaCommentRequest';
      case _i46.CreateUserListRequest():
        return 'CreateUserListRequest';
      case _i47.CurrentUserProfile():
        return 'CurrentUserProfile';
      case _i48.DeleteUserListRequest():
        return 'DeleteUserListRequest';
      case _i49.HomeFeedDto():
        return 'HomeFeedDto';
      case _i50.HomeMediaCardDto():
        return 'HomeMediaCardDto';
      case _i51.HomeSectionDto():
        return 'HomeSectionDto';
      case _i52.MediaCommentItemDto():
        return 'MediaCommentItemDto';
      case _i53.MediaCommentsPageDto():
        return 'MediaCommentsPageDto';
      case _i54.MediaDetailDto():
        return 'MediaDetailDto';
      case _i55.MediaExternalLinkDto():
        return 'MediaExternalLinkDto';
      case _i56.RenameUserListRequest():
        return 'RenameUserListRequest';
      case _i57.UpdateMediaCommentRequest():
        return 'UpdateMediaCommentRequest';
      case _i58.UserSettingsDto():
        return 'UserSettingsDto';
      case _i59.CompleteProfileRequest():
        return 'CompleteProfileRequest';
      case _i60.UserProfileExtra():
        return 'UserProfileExtra';
      case _i61.UserSettings():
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
    if (dataClassName == 'AddMediaToListRequest') {
      return deserialize<_i6.AddMediaToListRequest>(data['data']);
    }
    if (dataClassName == 'LibraryBucketDto') {
      return deserialize<_i7.LibraryBucketDto>(data['data']);
    }
    if (dataClassName == 'LibraryMediaPageDto') {
      return deserialize<_i8.LibraryMediaPageDto>(data['data']);
    }
    if (dataClassName == 'LibraryOverviewDto') {
      return deserialize<_i9.LibraryOverviewDto>(data['data']);
    }
    if (dataClassName == 'MarkViewedRequest') {
      return deserialize<_i10.MarkViewedRequest>(data['data']);
    }
    if (dataClassName == 'RemoveMediaFromListRequest') {
      return deserialize<_i11.RemoveMediaFromListRequest>(data['data']);
    }
    if (dataClassName == 'SetMediaRatingRequest') {
      return deserialize<_i12.SetMediaRatingRequest>(data['data']);
    }
    if (dataClassName == 'SetMediaVisibilityRequest') {
      return deserialize<_i13.SetMediaVisibilityRequest>(data['data']);
    }
    if (dataClassName == 'ToggleFavoriteRequest') {
      return deserialize<_i14.ToggleFavoriteRequest>(data['data']);
    }
    if (dataClassName == 'ExternalProvider') {
      return deserialize<_i15.ExternalProvider>(data['data']);
    }
    if (dataClassName == 'ExternalProviderTranslation') {
      return deserialize<_i16.ExternalProviderTranslation>(data['data']);
    }
    if (dataClassName == 'Genre') {
      return deserialize<_i17.Genre>(data['data']);
    }
    if (dataClassName == 'GenreTranslation') {
      return deserialize<_i18.GenreTranslation>(data['data']);
    }
    if (dataClassName == 'MediaAlias') {
      return deserialize<_i19.MediaAlias>(data['data']);
    }
    if (dataClassName == 'MediaCountryPolicy') {
      return deserialize<_i20.MediaCountryPolicy>(data['data']);
    }
    if (dataClassName == 'MediaExternalLink') {
      return deserialize<_i21.MediaExternalLink>(data['data']);
    }
    if (dataClassName == 'MediaFrame') {
      return deserialize<_i22.MediaFrame>(data['data']);
    }
    if (dataClassName == 'MediaGenre') {
      return deserialize<_i23.MediaGenre>(data['data']);
    }
    if (dataClassName == 'MediaItem') {
      return deserialize<_i24.MediaItem>(data['data']);
    }
    if (dataClassName == 'MediaTranslation') {
      return deserialize<_i25.MediaTranslation>(data['data']);
    }
    if (dataClassName == 'MediaType') {
      return deserialize<_i26.MediaType>(data['data']);
    }
    if (dataClassName == 'MediaTypeTranslation') {
      return deserialize<_i27.MediaTypeTranslation>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_i28.Greeting>(data['data']);
    }
    if (dataClassName == 'MediaComment') {
      return deserialize<_i29.MediaComment>(data['data']);
    }
    if (dataClassName == 'MediaRating') {
      return deserialize<_i30.MediaRating>(data['data']);
    }
    if (dataClassName == 'UserList') {
      return deserialize<_i31.UserList>(data['data']);
    }
    if (dataClassName == 'UserListItem') {
      return deserialize<_i32.UserListItem>(data['data']);
    }
    if (dataClassName == 'UserMediaState') {
      return deserialize<_i33.UserMediaState>(data['data']);
    }
    if (dataClassName == 'MediaFeatureProfile') {
      return deserialize<_i34.MediaFeatureProfile>(data['data']);
    }
    if (dataClassName == 'RecommendationBatch') {
      return deserialize<_i35.RecommendationBatch>(data['data']);
    }
    if (dataClassName == 'UserRecommendation') {
      return deserialize<_i36.UserRecommendation>(data['data']);
    }
    if (dataClassName == 'UserTasteProfile') {
      return deserialize<_i37.UserTasteProfile>(data['data']);
    }
    if (dataClassName == 'MediaSearchFilterOptionDto') {
      return deserialize<_i38.MediaSearchFilterOptionDto>(data['data']);
    }
    if (dataClassName == 'MediaSearchFiltersDto') {
      return deserialize<_i39.MediaSearchFiltersDto>(data['data']);
    }
    if (dataClassName == 'MediaSearchItemDto') {
      return deserialize<_i40.MediaSearchItemDto>(data['data']);
    }
    if (dataClassName == 'MediaSearchPageDto') {
      return deserialize<_i41.MediaSearchPageDto>(data['data']);
    }
    if (dataClassName == 'MediaSearchRequest') {
      return deserialize<_i42.MediaSearchRequest>(data['data']);
    }
    if (dataClassName == 'AppApiException') {
      return deserialize<_i43.AppApiException>(data['data']);
    }
    if (dataClassName == 'AppBootstrap') {
      return deserialize<_i44.AppBootstrap>(data['data']);
    }
    if (dataClassName == 'CreateMediaCommentRequest') {
      return deserialize<_i45.CreateMediaCommentRequest>(data['data']);
    }
    if (dataClassName == 'CreateUserListRequest') {
      return deserialize<_i46.CreateUserListRequest>(data['data']);
    }
    if (dataClassName == 'CurrentUserProfile') {
      return deserialize<_i47.CurrentUserProfile>(data['data']);
    }
    if (dataClassName == 'DeleteUserListRequest') {
      return deserialize<_i48.DeleteUserListRequest>(data['data']);
    }
    if (dataClassName == 'HomeFeedDto') {
      return deserialize<_i49.HomeFeedDto>(data['data']);
    }
    if (dataClassName == 'HomeMediaCardDto') {
      return deserialize<_i50.HomeMediaCardDto>(data['data']);
    }
    if (dataClassName == 'HomeSectionDto') {
      return deserialize<_i51.HomeSectionDto>(data['data']);
    }
    if (dataClassName == 'MediaCommentItemDto') {
      return deserialize<_i52.MediaCommentItemDto>(data['data']);
    }
    if (dataClassName == 'MediaCommentsPageDto') {
      return deserialize<_i53.MediaCommentsPageDto>(data['data']);
    }
    if (dataClassName == 'MediaDetailDto') {
      return deserialize<_i54.MediaDetailDto>(data['data']);
    }
    if (dataClassName == 'MediaExternalLinkDto') {
      return deserialize<_i55.MediaExternalLinkDto>(data['data']);
    }
    if (dataClassName == 'RenameUserListRequest') {
      return deserialize<_i56.RenameUserListRequest>(data['data']);
    }
    if (dataClassName == 'UpdateMediaCommentRequest') {
      return deserialize<_i57.UpdateMediaCommentRequest>(data['data']);
    }
    if (dataClassName == 'UserSettingsDto') {
      return deserialize<_i58.UserSettingsDto>(data['data']);
    }
    if (dataClassName == 'CompleteProfileRequest') {
      return deserialize<_i59.CompleteProfileRequest>(data['data']);
    }
    if (dataClassName == 'UserProfileExtra') {
      return deserialize<_i60.UserProfileExtra>(data['data']);
    }
    if (dataClassName == 'UserSettings') {
      return deserialize<_i61.UserSettings>(data['data']);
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
      case _i15.ExternalProvider:
        return _i15.ExternalProvider.t;
      case _i16.ExternalProviderTranslation:
        return _i16.ExternalProviderTranslation.t;
      case _i17.Genre:
        return _i17.Genre.t;
      case _i18.GenreTranslation:
        return _i18.GenreTranslation.t;
      case _i19.MediaAlias:
        return _i19.MediaAlias.t;
      case _i20.MediaCountryPolicy:
        return _i20.MediaCountryPolicy.t;
      case _i21.MediaExternalLink:
        return _i21.MediaExternalLink.t;
      case _i22.MediaFrame:
        return _i22.MediaFrame.t;
      case _i23.MediaGenre:
        return _i23.MediaGenre.t;
      case _i24.MediaItem:
        return _i24.MediaItem.t;
      case _i25.MediaTranslation:
        return _i25.MediaTranslation.t;
      case _i26.MediaType:
        return _i26.MediaType.t;
      case _i27.MediaTypeTranslation:
        return _i27.MediaTypeTranslation.t;
      case _i29.MediaComment:
        return _i29.MediaComment.t;
      case _i30.MediaRating:
        return _i30.MediaRating.t;
      case _i31.UserList:
        return _i31.UserList.t;
      case _i32.UserListItem:
        return _i32.UserListItem.t;
      case _i33.UserMediaState:
        return _i33.UserMediaState.t;
      case _i34.MediaFeatureProfile:
        return _i34.MediaFeatureProfile.t;
      case _i35.RecommendationBatch:
        return _i35.RecommendationBatch.t;
      case _i36.UserRecommendation:
        return _i36.UserRecommendation.t;
      case _i37.UserTasteProfile:
        return _i37.UserTasteProfile.t;
      case _i60.UserProfileExtra:
        return _i60.UserProfileExtra.t;
      case _i61.UserSettings:
        return _i61.UserSettings.t;
    }
    return null;
  }

  @override
  List<_i2.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  String getModuleName() => 'view_media_mix';
}
