import 'package:get_it/get_it.dart';
import '../network/api_client.dart';
import '../network/api_interceptor.dart';
import '../network/session_manager.dart';
import '../../features/auth/data/datasources/auth_remote_datasource.dart';
import '../../features/auth/data/repositories/auth_repository_impl.dart';
import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/auth/presentation/bloc/auth_bloc.dart';
import '../../features/catalog/data/datasources/product_remote_datasource.dart';
import '../../features/catalog/data/repositories/product_repository_impl.dart';
import '../../features/catalog/domain/repositories/product_repository.dart';
import '../../features/catalog/presentation/bloc/product_list_bloc.dart';
import '../../features/cart/data/datasources/cart_remote_datasource.dart';
import '../../features/cart/data/repositories/cart_repository_impl.dart';
import '../../features/cart/domain/repositories/cart_repository.dart';
import '../../features/cart/presentation/bloc/cart_bloc.dart';

final sl = GetIt.instance;

Future<void> initDependencies() async {
  // Core
  final sessionManager = SessionManager();
  await sessionManager.init();
  sl.registerSingleton<SessionManager>(sessionManager);

  sl.registerSingleton<AuthInterceptor>(
    AuthInterceptor(sessionManager: sl()),
  );

  sl.registerSingleton<ApiClient>(
    ApiClient(authInterceptor: sl()),
  );

  // Auth
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSource(dio: sl<ApiClient>().dio),
  );
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      remoteDataSource: sl(),
      sessionManager: sl(),
    ),
  );
  sl.registerFactory<AuthBloc>(
    () => AuthBloc(authRepository: sl()),
  );

  // Catalog
  sl.registerLazySingleton<ProductRemoteDataSource>(
    () => ProductRemoteDataSource(dio: sl<ApiClient>().dio),
  );
  sl.registerLazySingleton<ProductRepository>(
    () => ProductRepositoryImpl(remoteDataSource: sl()),
  );
  sl.registerFactory<ProductListBloc>(
    () => ProductListBloc(productRepository: sl()),
  );

  // Cart
  sl.registerLazySingleton<CartRemoteDataSource>(
    () => CartRemoteDataSource(dio: sl<ApiClient>().dio),
  );
  sl.registerLazySingleton<CartRepository>(
    () => CartRepositoryImpl(
      remoteDataSource: sl(),
      sessionManager: sl(),
    ),
  );
  sl.registerFactory<CartBloc>(
    () => CartBloc(cartRepository: sl()),
  );
}
