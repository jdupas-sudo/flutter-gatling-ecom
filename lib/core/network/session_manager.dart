import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SessionManager {
  final FlutterSecureStorage _storage;

  String? _sessionId;
  String? _accessToken;

  String? get sessionId => _sessionId;
  String? get accessToken => _accessToken;
  bool get isAuthenticated => _accessToken != null && _accessToken!.isNotEmpty;

  SessionManager({FlutterSecureStorage? storage})
      : _storage = storage ?? const FlutterSecureStorage();

  Future<void> init() async {
    _sessionId = await _storage.read(key: 'session_id');
    _accessToken = await _storage.read(key: 'access_token');
  }

  Future<void> saveSession(String sessionId) async {
    _sessionId = sessionId;
    await _storage.write(key: 'session_id', value: sessionId);
  }

  Future<void> saveAuth(String accessToken) async {
    _accessToken = accessToken;
    await _storage.write(key: 'access_token', value: accessToken);
  }

  Future<void> clearAuth() async {
    _accessToken = null;
    await _storage.delete(key: 'access_token');
  }

  Future<void> clearAll() async {
    _sessionId = null;
    _accessToken = null;
    await _storage.deleteAll();
  }
}
