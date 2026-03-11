import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/home_repository.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit(this._repository) : super(const HomeState.initial());

  final HomeRepository _repository;

  Future<void> load({
    required String localeCode,
  }) async {
    emit(state.copyWith(status: HomeStatus.loading, errorMessage: null));

    try {
      final sections = await _repository.fetchSections(
        localeCode: localeCode,
      );

      emit(
        state.copyWith(
          status: HomeStatus.success,
          sections: sections,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: HomeStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}