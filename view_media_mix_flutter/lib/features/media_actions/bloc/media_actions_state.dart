import 'package:equatable/equatable.dart';

class MediaActionsState extends Equatable {
  const MediaActionsState({
    this.isBusy = false,
  });

  final bool isBusy;

  MediaActionsState copyWith({
    bool? isBusy,
  }) {
    return MediaActionsState(
      isBusy: isBusy ?? this.isBusy,
    );
  }

  @override
  List<Object?> get props => [isBusy];
}