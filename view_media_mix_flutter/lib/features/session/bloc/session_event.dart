import 'package:equatable/equatable.dart';

sealed class SessionEvent extends Equatable {
  const SessionEvent();

  @override
  List<Object?> get props => [];
}

class SessionStarted extends SessionEvent {
  const SessionStarted();
}

class SessionRefreshRequested extends SessionEvent {
  const SessionRefreshRequested();
}

class SessionSignedOutRequested extends SessionEvent {
  const SessionSignedOutRequested();
}