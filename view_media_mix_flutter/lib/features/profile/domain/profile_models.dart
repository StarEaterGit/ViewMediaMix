import 'package:equatable/equatable.dart';
import 'package:view_media_mix_client/view_media_mix_client.dart';

import '../../home/domain/home_models.dart';

enum ProfileMediaKind {
  hidden,
  history,
  excluded,
}

class ProfileVm extends Equatable {
  const ProfileVm({
    required this.id,
    required this.authUserId,
    required this.nickname,
    required this.email,
    required this.avatarUrl,
    required this.countryCode,
    required this.birthDate,
    required this.preferredLocale,
    required this.isCompleted,
    required this.themeMode,
    required this.interfaceLocale,
    required this.showSensitiveGenres,
    required this.recommendationAlgorithm,
    required this.hiddenCount,
    required this.historyCount,
    required this.excludedCount,
    required this.favoritesCount,
    required this.ratedCount,
    required this.listsCount,
    required this.aiProviders,
    required this.aiConfigs,
    required this.aiConnectionMode,
    required this.aiServerRegionLabel,
  });

  final String id;
  final String authUserId;
  final String? nickname;
  final String? email;
  final String? avatarUrl;
  final String? countryCode;
  final DateTime? birthDate;
  final String? preferredLocale;
  final bool isCompleted;

  final String themeMode;
  final String interfaceLocale;
  final bool showSensitiveGenres;
  final String recommendationAlgorithm;

  final int hiddenCount;
  final int historyCount;
  final int excludedCount;
  final int favoritesCount;
  final int ratedCount;
  final int listsCount;

  final List<AiProviderDescriptor> aiProviders;
  final List<AiProviderConfigDto> aiConfigs;
  final String aiConnectionMode;
  final String? aiServerRegionLabel;

  int? get age {
    final birthDate = this.birthDate;
    if (birthDate == null) return null;

    final now = DateTime.now();
    var age = now.year - birthDate.year;
    final hadBirthday = now.month > birthDate.month ||
        (now.month == birthDate.month && now.day >= birthDate.day);
    if (!hadBirthday) age -= 1;
    return age;
  }

  bool get isAdult => (age ?? 0) >= 18;

  @override
  List<Object?> get props => [
    id,
    authUserId,
    nickname,
    email,
    avatarUrl,
    countryCode,
    birthDate,
    preferredLocale,
    isCompleted,
    themeMode,
    interfaceLocale,
    showSensitiveGenres,
    recommendationAlgorithm,
    hiddenCount,
    historyCount,
    excludedCount,
    favoritesCount,
    ratedCount,
    listsCount,
    aiProviders,
    aiConfigs,
    aiConnectionMode,
    aiServerRegionLabel,
  ];
}

class ProfileMediaPageVm extends Equatable {
  const ProfileMediaPageVm({
    required this.items,
    required this.nextOffset,
  });

  final List<MediaCardVm> items;
  final int? nextOffset;

  @override
  List<Object?> get props => [items, nextOffset];
}