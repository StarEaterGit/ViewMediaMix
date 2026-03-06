import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/bootstrap_repository.dart';
import '../data/session_repository.dart';
import 'session_event.dart';
import 'session_state.dart';

class SessionBloc extends Bloc<SessionEvent, SessionState> {
  SessionBloc({
    required SessionRepository sessionRepository,
    required BootstrapRepository bootstrapRepository,
  })  : _sessionRepository = sessionRepository,
        _bootstrapRepository = bootstrapRepository,
        super(const SessionState.unknown()) {
    on<SessionStarted>(_onRefresh);
    on<SessionRefreshRequested>(_onRefresh);
    on<SessionSignedOutRequested>(_onSignOut);
  }

  final SessionRepository _sessionRepository;
  final BootstrapRepository _bootstrapRepository;

  Future<void> _onRefresh(
      SessionEvent event,
      Emitter<SessionState> emit,
      ) async {
    try {
      if (!_sessionRepository.isAuthenticated) {
        emit(const SessionState(status: SessionStatus.unauthenticated));
        return;
      }

      final bootstrap = await _bootstrapRepository.fetch();

      if (!bootstrap.profileCompleted) {
        emit(
          SessionState(
            status: SessionStatus.profileSetupRequired,
            bootstrap: bootstrap,
          ),
        );
        return;
      }

      emit(
        SessionState(
          status: SessionStatus.authenticated,
          bootstrap: bootstrap,
        ),
      );
    } catch (e) {
      emit(
        SessionState(
          status: SessionStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> _onSignOut(
      SessionSignedOutRequested event,
      Emitter<SessionState> emit,
      ) async {
    await _sessionRepository.signOut();
    emit(const SessionState(status: SessionStatus.unauthenticated));
  }
}