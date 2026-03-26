class ServerException implements Exception {
  final String message;
  final int? statusCode;

  const ServerException({this.message = 'Server error', this.statusCode});

  @override
  String toString() => 'ServerException: $message (status: $statusCode)';
}

class CacheException implements Exception {
  final String message;
  const CacheException({this.message = 'Cache error'});
}

class AuthException implements Exception {
  final String message;
  const AuthException({this.message = 'Auth error'});
}
