import '../entities/auth_session.dart';

abstract class AuthRepository {
  Future<AuthSession?> getSavedSession();
  Future<bool> login(String email, String pin, bool remember);
  Future<bool> validatePin(String pin);
  Future<void> logout();
}
