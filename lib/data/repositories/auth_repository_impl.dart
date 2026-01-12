import '../../domain/entities/auth_session.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_secure_storage.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthSecureStorage storage;

  AuthRepositoryImpl(this.storage);

  @override
  Future<AuthSession?> getSavedSession() {
    return storage.loadSession();
  }

  @override
  Future<bool> login(String email, String pin, bool remember) async {
    await storage.saveSession(email, pin, remember);
    return true;
  }

  @override
  Future<bool> validatePin(String pin) {
    return storage.validate(pin);
  }

  @override
  Future<void> logout() {
    return storage.clear();
  }
}
