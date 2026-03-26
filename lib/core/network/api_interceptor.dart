import 'package:dio/dio.dart';
import 'session_manager.dart';

class AuthInterceptor extends Interceptor {
  final SessionManager sessionManager;

  AuthInterceptor({required this.sessionManager});

  @override
  void onRequest(
      RequestOptions options, RequestInterceptorHandler handler) async {
    final token = sessionManager.accessToken;
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = token;
    }
    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (err.response?.statusCode == 401) {
      sessionManager.clearAuth();
    }
    handler.next(err);
  }
}
