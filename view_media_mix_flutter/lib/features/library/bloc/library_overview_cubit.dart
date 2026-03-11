import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/library_repository.dart';
import '../domain/library_models.dart';
import 'library_overview_state.dart';

class LibraryOverviewCubit extends Cubit<LibraryOverviewState> {
  LibraryOverviewCubit(this._repository)
      : super(const LibraryOverviewState.initial());

  final LibraryRepository _repository;

  Future<void> load({
    required String localeCode,
  }) async {
    emit(
      state.copyWith(
        status: LibraryOverviewStatus.loading,
        errorMessage: null,
      ),
    );

    try {
      final overview = await _repository.fetchOverview(
        localeCode: localeCode,
      );

      emit(
        state.copyWith(
          status: LibraryOverviewStatus.success,
          overview: overview,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: LibraryOverviewStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> createUserList({
    required String localeCode,
    required String name,
  }) async {
    await _repository.createUserList(name: name);
    await load(localeCode: localeCode);
  }

  Future<void> renameUserList({
    required String localeCode,
    required String listId,
    required String name,
  }) async {
    await _repository.renameUserList(
      listId: listId,
      name: name,
    );
    await load(localeCode: localeCode);
  }

  Future<void> deleteUserList({
    required String localeCode,
    required String listId,
  }) async {
    await _repository.deleteUserList(listId: listId);
    await load(localeCode: localeCode);
  }

  Future<String> buildShareText({
    required String localeCode,
    required LibraryBucketVm bucket,
  }) {
    return _repository.fetchShareText(
      bucket: bucket,
      localeCode: localeCode,
    );
  }
}