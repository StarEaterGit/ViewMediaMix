import 'package:flutter_bloc/flutter_bloc.dart';

import 'media_favorites_state.dart';

class MediaFavoritesCubit extends Cubit<MediaFavoritesState> {
  MediaFavoritesCubit() : super(const MediaFavoritesState());

  bool favoriteOf(
      String mediaId, {
        required bool fallback,
      }) {
    return state.values[mediaId] ?? fallback;
  }

  void seedFavorite(
      String mediaId,
      bool value,
      ) {
    if (state.values.containsKey(mediaId)) return;

    emit(
      state.copyWith(
        values: {
          ...state.values,
          mediaId: value,
        },
      ),
    );
  }

  void setFavorite(
      String mediaId,
      bool value,
      ) {
    emit(
      state.copyWith(
        values: {
          ...state.values,
          mediaId: value,
        },
      ),
    );
  }
}