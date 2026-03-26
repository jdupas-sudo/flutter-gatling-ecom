import '../../../../core/network/session_manager.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final SessionManager sessionManager;

  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.sessionManager,
  });

  @override
  Future<void> createSession() async {
    if (sessionManager.sessionId != null) return;
    final sessionId = await remoteDataSource.createSession();
    await sessionManager.saveSession(sessionId);
  }

  @override
  Future<User> login({
    required String username,
    required String password,
  }) async {
    final accessToken = await remoteDataSource.login(
      username: username,
      password: password,
    );
    await sessionManager.saveAuth(accessToken);
    return User(username: username, accessToken: accessToken);
  }

  @override
  Future<void> logout() async {
    await sessionManager.clearAuth();
  }

  @override
  bool get isAuthenticated => sessionManager.isAuthenticated;
}
