import '../entities/user.dart';

abstract class AuthRepository {
  Future<void> createSession();
  Future<User> login({required String username, required String password});
  Future<void> logout();
  bool get isAuthenticated;
}
