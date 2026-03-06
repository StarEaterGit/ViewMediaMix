import 'package:equatable/equatable.dart';
import 'package:view_media_mix_client/view_media_mix_client.dart';

enum SessionStatus {
  unknown,
  unauthenticated,
  profileSetupRequired,
  authenticated,
  failure,
}

class SessionState extends Equatable {
  const SessionState({
    required this.status,
    this.bootstrap,
    this.errorMessage,
  });

  const SessionState.unknown() : this(status: SessionStatus.unknown);

  final SessionStatus status;
  final AppBootstrap? bootstrap;
  final String? errorMessage;

  SessionState copyWith({
    SessionStatus? status,
    AppBootstrap? bootstrap,
    String? errorMessage,
  }) {
    return SessionState(
      status: status ?? this.status,
      bootstrap: bootstrap ?? this.bootstrap,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, bootstrap, errorMessage];
}