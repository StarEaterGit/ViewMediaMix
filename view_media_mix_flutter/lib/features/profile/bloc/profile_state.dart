import 'package:equatable/equatable.dart';

import '../domain/profile_models.dart';

enum ProfileStatus {
  initial,
  loading,
  success,
  failure,
}

class ProfileState extends Equatable {
  const ProfileState({
    required this.status,
    this.profile,
    this.errorMessage,
    this.isSaving = false,
    this.isUpdatingAvatar = false,
  });

  const ProfileState.initial()
      : this(
    status: ProfileStatus.initial,
  );

  final ProfileStatus status;
  final ProfileVm? profile;
  final String? errorMessage;
  final bool isSaving;
  final bool isUpdatingAvatar;

  ProfileState copyWith({
    ProfileStatus? status,
    ProfileVm? profile,
    String? errorMessage,
    bool? isSaving,
    bool? isUpdatingAvatar,
  }) {
    return ProfileState(
      status: status ?? this.status,
      profile: profile ?? this.profile,
      errorMessage: errorMessage,
      isSaving: isSaving ?? this.isSaving,
      isUpdatingAvatar: isUpdatingAvatar ?? this.isUpdatingAvatar,
    );
  }

  @override
  List<Object?> get props => [
    status,
    profile,
    errorMessage,
    isSaving,
    isUpdatingAvatar,
  ];
}