import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:habit_wallet_lite/domain/entities/auth_session.dart';

class AuthSecureStorage {
  static const _emailKey = 'email';
  static const _pinKey = 'pin';
  static const _rememberKey = 'remember';

  final _storage = const FlutterSecureStorage();

  Future<void> saveSession(
    String email,
    String pin,
    bool remember,
  ) async {
    await _storage.write(key: _emailKey, value: email);
    await _storage.write(key: _pinKey, value: pin);
    await _storage.write(key: _rememberKey, value: remember.toString());
  }

  Future<bool> validate(String pin) async {
    final storedPin = await _storage.read(key: _pinKey);
    return storedPin == pin;
  }

  Future<AuthSession?> loadSession() async {
    final remember = await _storage.read(key: _rememberKey);
    if (remember != 'true') return null;

    final email = await _storage.read(key: _emailKey);
    if (email == null) return null;

    return AuthSession(email: email, rememberMe: true);
  }

  Future<void> clear() async {
    await _storage.deleteAll();
  }
}
