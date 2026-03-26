import 'package:dio/dio.dart';
import '../../../../core/constants/api_constants.dart';
import '../../../../core/error/exceptions.dart';

class CartRemoteDataSource {
  final Dio dio;

  CartRemoteDataSource({required this.dio});

  Future<void> syncCart({
    required String sessionId,
    required List<Map<String, dynamic>> cartItems,
  }) async {
    try {
      await dio.post(
        ApiConstants.cart,
        data: {
          'sessionId': sessionId,
          'cart': cartItems,
        },
      );
    } on DioException catch (e) {
      throw ServerException(
        message: e.message ?? 'Failed to sync cart',
        statusCode: e.response?.statusCode,
      );
    }
  }

  Future<void> checkout({
    required String sessionId,
    required List<Map<String, dynamic>> cartItems,
  }) async {
    try {
      await dio.post(
        ApiConstants.checkout,
        data: {
          'sessionId': sessionId,
          'cart': cartItems,
        },
      );
    } on DioException catch (e) {
      throw ServerException(
        message: e.message ?? 'Checkout failed',
        statusCode: e.response?.statusCode,
      );
    }
  }
}
