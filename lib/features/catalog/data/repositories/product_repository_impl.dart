import '../../domain/entities/product.dart';
import '../../domain/repositories/product_repository.dart';
import '../datasources/product_remote_datasource.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductRemoteDataSource remoteDataSource;

  ProductRepositoryImpl({required this.remoteDataSource});

  @override
  Future<ProductsResponse> getProducts({required int page}) async {
    final result = await remoteDataSource.getProducts(page: page);
    return ProductsResponse(
      products: result.products,
      totalPages: result.totalPages,
    );
  }

  @override
  Future<ProductsResponse> searchProducts({required String query}) async {
    final result = await remoteDataSource.searchProducts(query: query);
    return ProductsResponse(
      products: result.products,
      totalPages: result.totalPages,
    );
  }

  @override
  Future<Product> getProductById({required int id}) async {
    return await remoteDataSource.getProductById(id: id);
  }
}
