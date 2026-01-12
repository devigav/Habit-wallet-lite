import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:habit_wallet_lite/domain/repositories/auth_repository.dart';


import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository repo;

  AuthBloc(this.repo) : super(AuthLoading()) {
    on<AppStarted>((_, emit) async {
      final session = await repo.getSavedSession();
      if (session != null) {
        emit(Authenticated(session.email));
      } else {
        emit(Unauthenticated());
      }
    });

    on<LoginRequested>((e, emit) async {
      await repo.login(e.email, e.pin, e.remember);
      emit(Authenticated(e.email));
    });

    on<PinEntered>((e, emit) async {
      final valid = await repo.validatePin(e.pin);
      if (valid) {
        final session = await repo.getSavedSession();
        emit(Authenticated(session!.email));
      } else {
        emit(AuthError('Invalid PIN'));
      }
    });

    on<LogoutRequested>((_, emit) async {
      await repo.logout();
      emit(Unauthenticated());
    });
  }
}
