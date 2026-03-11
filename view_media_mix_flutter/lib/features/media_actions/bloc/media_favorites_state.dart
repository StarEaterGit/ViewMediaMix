import 'package:equatable/equatable.dart';

class MediaFavoritesState extends Equatable {
  const MediaFavoritesState({
    this.values = const {},
  });

  final Map<String, bool> values;

  MediaFavoritesState copyWith({
    Map<String, bool>? values,
  }) {
    return MediaFavoritesState(
      values: values ?? this.values,
    );
  }

  @override
  List<Object?> get props => [values];
}