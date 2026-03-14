import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

import '../data/profile_repository.dart';
import 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit(this._repository) : super(const ProfileState.initial());

  final ProfileRepository _repository;

  Future<void> load() async {
    emit(state.copyWith(status: ProfileStatus.loading, errorMessage: null));

    try {
      final profile = await _repository.fetchOverview();
      emit(
        state.copyWith(
          status: ProfileStatus.success,
          profile: profile,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: ProfileStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> saveSettings({
    required String themeMode,
    required String interfaceLocale,
    required bool showSensitiveGenres,
    required String recommendationAlgorithm,
  }) async {
    emit(state.copyWith(isSaving: true, errorMessage: null));

    try {
      final profile = await _repository.updateSettings(
        themeMode: themeMode,
        interfaceLocale: interfaceLocale,
        showSensitiveGenres: showSensitiveGenres,
        recommendationAlgorithm: recommendationAlgorithm,
      );

      emit(
        state.copyWith(
          profile: profile,
          isSaving: false,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          isSaving: false,
          errorMessage: e.toString(),
        ),
      );
      rethrow;
    }
  }

  Future<void> setAvatar(XFile file) async {
    emit(state.copyWith(isUpdatingAvatar: true, errorMessage: null));

    try {
      await _repository.setAvatar(file);
      final profile = await _repository.fetchOverview();

      emit(
        state.copyWith(
          profile: profile,
          isUpdatingAvatar: false,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          isUpdatingAvatar: false,
          errorMessage: e.toString(),
        ),
      );
      rethrow;
    }
  }

  Future<void> removeAvatar() async {
    emit(state.copyWith(isUpdatingAvatar: true, errorMessage: null));

    try {
      await _repository.removeAvatar();
      final profile = await _repository.fetchOverview();

      emit(
        state.copyWith(
          profile: profile,
          isUpdatingAvatar: false,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          isUpdatingAvatar: false,
          errorMessage: e.toString(),
        ),
      );
      rethrow;
    }
  }
}