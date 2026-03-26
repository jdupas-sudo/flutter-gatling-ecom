import '../entities/product.dart';

class ProductsResponse {
  final List<Product> products;
  final int totalPages;

  const ProductsResponse({required this.products, required this.totalPages});
}

abstract class ProductRepository {
  Future<ProductsResponse> getProducts({required int page});
  Future<ProductsResponse> searchProducts({required String query});
  Future<Product> getProductById({required int id});
}
