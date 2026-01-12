abstract class AuthEvent {}

class AppStarted extends AuthEvent {}

class LoginRequested extends AuthEvent {
  final String email;
  final String pin;
  final bool remember;

  LoginRequested(this.email, this.pin, this.remember);
}

class PinEntered extends AuthEvent {
  final String pin;

  PinEntered(this.pin);
}

class LogoutRequested extends AuthEvent {}
