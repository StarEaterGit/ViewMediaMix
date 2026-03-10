import 'package:equatable/equatable.dart';

import '../domain/home_models.dart';

enum HomeStatus {
  initial,
  loading,
  success,
  failure,
}

class HomeState extends Equatable {
  const HomeState({
    required this.status,
    this.sections = const [],
    this.errorMessage,
  });

  const HomeState.initial() : this(status: HomeStatus.initial);

  final HomeStatus status;
  final List<HomeSectionVm> sections;
  final String? errorMessage;

  HomeState copyWith({
    HomeStatus? status,
    List<HomeSectionVm>? sections,
    String? errorMessage,
  }) {
    return HomeState(
      status: status ?? this.status,
      sections: sections ?? this.sections,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, sections, errorMessage];
}