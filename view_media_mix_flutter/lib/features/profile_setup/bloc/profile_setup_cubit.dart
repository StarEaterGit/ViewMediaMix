import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/profile_repository_setup.dart';

enum ProfileSetupStatus {
  initial,
  submitting,
  success,
  failure,
}

class ProfileSetupState extends Equatable {
  const ProfileSetupState({
    required this.status,
    this.errorMessage,
  });

  const ProfileSetupState.initial() : this(status: ProfileSetupStatus.initial);

  final ProfileSetupStatus status;
  final String? errorMessage;

  ProfileSetupState copyWith({
    ProfileSetupStatus? status,
    String? errorMessage,
  }) {
    return ProfileSetupState(
      status: status ?? this.status,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, errorMessage];
}

class ProfileSetupCubit extends Cubit<ProfileSetupState> {
  ProfileSetupCubit(this._repository) : super(const ProfileSetupState.initial());

  final ProfileRepositorySetup _repository;

  Future<void> submit({
    required String nickname,
    required String countryCode,
    required DateTime birthDate,
    required String preferredLocale,
  }) async {
    emit(state.copyWith(status: ProfileSetupStatus.submitting, errorMessage: null));

    try {
      final isAvailable = await _repository.isNicknameAvailable(nickname);

      if (!isAvailable) {
        emit(
          state.copyWith(
            status: ProfileSetupStatus.failure,
            errorMessage: 'nickname_taken',
          ),
        );
        return;
      }

      await _repository.completeProfile(
        nickname: nickname,
        countryCode: countryCode,
        birthDate: birthDate,
        preferredLocale: preferredLocale,
      );

      emit(state.copyWith(status: ProfileSetupStatus.success));
    } catch (e) {
      emit(
        state.copyWith(
          status: ProfileSetupStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}