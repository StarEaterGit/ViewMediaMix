import 'package:equatable/equatable.dart';

import '../domain/library_models.dart';

enum LibraryOverviewStatus {
  initial,
  loading,
  success,
  failure,
}

class LibraryOverviewState extends Equatable {
  const LibraryOverviewState({
    required this.status,
    this.overview,
    this.errorMessage,
  });

  const LibraryOverviewState.initial()
      : this(status: LibraryOverviewStatus.initial);

  final LibraryOverviewStatus status;
  final LibraryOverviewVm? overview;
  final String? errorMessage;

  LibraryOverviewState copyWith({
    LibraryOverviewStatus? status,
    LibraryOverviewVm? overview,
    String? errorMessage,
  }) {
    return LibraryOverviewState(
      status: status ?? this.status,
      overview: overview ?? this.overview,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, overview, errorMessage];
}