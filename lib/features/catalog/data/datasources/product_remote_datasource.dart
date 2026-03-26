import 'package:dio/dio.dart';
import '../../../../core/constants/api_constants.dart';
import '../../../../core/error/exceptions.dart';
import '../models/product_model.dart';

class ProductRemoteDataSource {
  final Dio dio;

  ProductRemoteDataSource({required this.dio});

  Future<({List<ProductModel> products, int totalPages})> getProducts({
    required int page,
  }) async {
    try {
      final response = await dio.get(
        ApiConstants.products,
        queryParameters: {'page': page},
      );
      final data = response.data;
      final products = (data['products'] as List)
          .map((json) => ProductModel.fromJson(json as Map<String, dynamic>))
          .toList();
      final totalPages = data['totalPages'] as int? ?? 4;
      return (products: products, totalPages: totalPages);
    } on DioException catch (e) {
      throw ServerException(
        message: e.message ?? 'Failed to fetch products',
        statusCode: e.response?.statusCode,
      );
    }
  }

  Future<({List<ProductModel> products, int totalPages})> searchProducts({
    required String query,
  }) async {
    try {
      final response = await dio.get(
        ApiConstants.products,
        queryParameters: {'search': query},
      );
      final data = response.data;
      final products = (data['products'] as List)
          .map((json) => ProductModel.fromJson(json as Map<String, dynamic>))
          .toList();
      final totalPages = data['totalPages'] as int? ?? 1;
      return (products: products, totalPages: totalPages);
    } on DioException catch (e) {
      throw ServerException(
        message: e.message ?? 'Search failed',
        statusCode: e.response?.statusCode,
      );
    }
  }

  Future<ProductModel> getProductById({required int id}) async {
    try {
      final response = await dio.get('${ApiConstants.products}/$id');
      return ProductModel.fromJson(response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      throw ServerException(
        message: e.message ?? 'Failed to fetch product',
        statusCode: e.response?.statusCode,
      );
    }
  }
}
