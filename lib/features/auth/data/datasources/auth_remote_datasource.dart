import 'package:dio/dio.dart';
import '../../../../core/constants/api_constants.dart';
import '../../../../core/error/exceptions.dart';

class AuthRemoteDataSource {
  final Dio dio;

  AuthRemoteDataSource({required this.dio});

  Future<String> createSession() async {
    try {
      final response = await dio.get(ApiConstants.session);
      return response.data['sessionId'] as String;
    } on DioException catch (e) {
      throw ServerException(
        message: e.message ?? 'Failed to create session',
        statusCode: e.response?.statusCode,
      );
    }
  }

  Future<String> login({
    required String username,
    required String password,
  }) async {
    try {
      final response = await dio.post(
        ApiConstants.login,
        data: 'username=$username&password=$password',
        options: Options(
          contentType: 'application/x-www-form-urlencoded',
        ),
      );
      return response.data['accessToken'] as String;
    } on DioException catch (e) {
      if (e.response?.statusCode == 401 || e.response?.statusCode == 400) {
        throw const AuthException(message: 'Invalid username or password');
      }
      throw ServerException(
        message: e.message ?? 'Login failed',
        statusCode: e.response?.statusCode,
      );
    }
  }
}
