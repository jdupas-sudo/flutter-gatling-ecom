import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/error/exceptions.dart';
import '../../domain/entities/product.dart';
import '../../domain/repositories/product_repository.dart';

// Events
abstract class ProductListEvent extends Equatable {
  const ProductListEvent();
  @override
  List<Object?> get props => [];
}

class ProductListFetch extends ProductListEvent {
  final int page;
  const ProductListFetch({this.page = 0});
  @override
  List<Object?> get props => [page];
}

class ProductListSearch extends ProductListEvent {
  final String query;
  const ProductListSearch({required this.query});
  @override
  List<Object?> get props => [query];
}

class ProductListClearSearch extends ProductListEvent {}

// States
abstract class ProductListState extends Equatable {
  const ProductListState();
  @override
  List<Object?> get props => [];
}

class ProductListInitial extends ProductListState {}

class ProductListLoading extends ProductListState {}

class ProductListLoaded extends ProductListState {
  final List<Product> products;
  final int currentPage;
  final int totalPages;
  final String? searchQuery;

  const ProductListLoaded({
    required this.products,
    required this.currentPage,
    required this.totalPages,
    this.searchQuery,
  });

  @override
  List<Object?> get props => [products, currentPage, totalPages, searchQuery];
}

class ProductListError extends ProductListState {
  final String message;
  const ProductListError(this.message);
  @override
  List<Object?> get props => [message];
}

// BLoC
class ProductListBloc extends Bloc<ProductListEvent, ProductListState> {
  final ProductRepository productRepository;

  ProductListBloc({required this.productRepository})
      : super(ProductListInitial()) {
    on<ProductListFetch>(_onFetch);
    on<ProductListSearch>(_onSearch);
    on<ProductListClearSearch>(_onClearSearch);
  }

  Future<void> _onFetch(
      ProductListFetch event, Emitter<ProductListState> emit) async {
    emit(ProductListLoading());
    try {
      final response =
          await productRepository.getProducts(page: event.page);
      emit(ProductListLoaded(
        products: response.products,
        currentPage: event.page,
        totalPages: response.totalPages,
      ));
    } on ServerException catch (e) {
      emit(ProductListError(e.message));
    } catch (e) {
      emit(ProductListError(e.toString()));
    }
  }

  Future<void> _onSearch(
      ProductListSearch event, Emitter<ProductListState> emit) async {
    if (event.query.isEmpty) {
      add(const ProductListFetch());
      return;
    }
    emit(ProductListLoading());
    try {
      final response =
          await productRepository.searchProducts(query: event.query);
      emit(ProductListLoaded(
        products: response.products,
        currentPage: 0,
        totalPages: response.totalPages,
        searchQuery: event.query,
      ));
    } on ServerException catch (e) {
      emit(ProductListError(e.message));
    } catch (e) {
      emit(ProductListError(e.toString()));
    }
  }

  Future<void> _onClearSearch(
      ProductListClearSearch event, Emitter<ProductListState> emit) async {
    add(const ProductListFetch());
  }
}
