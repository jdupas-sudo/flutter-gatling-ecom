import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../catalog/domain/entities/product.dart';
import '../../domain/entities/cart_item.dart';
import '../../domain/repositories/cart_repository.dart';

// Events
abstract class CartEvent extends Equatable {
  const CartEvent();
  @override
  List<Object?> get props => [];
}

class CartAddItem extends CartEvent {
  final Product product;
  final int quantity;
  const CartAddItem({required this.product, this.quantity = 1});
  @override
  List<Object?> get props => [product, quantity];
}

class CartRemoveItem extends CartEvent {
  final int productId;
  const CartRemoveItem({required this.productId});
  @override
  List<Object?> get props => [productId];
}

class CartUpdateQuantity extends CartEvent {
  final int productId;
  final int quantity;
  const CartUpdateQuantity({required this.productId, required this.quantity});
  @override
  List<Object?> get props => [productId, quantity];
}

class CartCheckout extends CartEvent {}

class CartClear extends CartEvent {}

// States
class CartState extends Equatable {
  final List<CartItem> items;
  final int totalItems;
  final int totalPrice;
  final bool isLoading;
  final String? error;
  final bool checkoutSuccess;

  const CartState({
    this.items = const [],
    this.totalItems = 0,
    this.totalPrice = 0,
    this.isLoading = false,
    this.error,
    this.checkoutSuccess = false,
  });

  CartState copyWith({
    List<CartItem>? items,
    int? totalItems,
    int? totalPrice,
    bool? isLoading,
    String? error,
    bool? checkoutSuccess,
  }) {
    return CartState(
      items: items ?? this.items,
      totalItems: totalItems ?? this.totalItems,
      totalPrice: totalPrice ?? this.totalPrice,
      isLoading: isLoading ?? this.isLoading,
      error: error,
      checkoutSuccess: checkoutSuccess ?? false,
    );
  }

  @override
  List<Object?> get props =>
      [items, totalItems, totalPrice, isLoading, error, checkoutSuccess];
}

// BLoC
class CartBloc extends Bloc<CartEvent, CartState> {
  final CartRepository cartRepository;

  CartBloc({required this.cartRepository}) : super(const CartState()) {
    on<CartAddItem>(_onAddItem);
    on<CartRemoveItem>(_onRemoveItem);
    on<CartUpdateQuantity>(_onUpdateQuantity);
    on<CartCheckout>(_onCheckout);
    on<CartClear>(_onClear);
  }

  void _emitUpdatedState(Emitter<CartState> emit) {
    emit(state.copyWith(
      items: cartRepository.items,
      totalItems: cartRepository.totalItems,
      totalPrice: cartRepository.totalPrice,
    ));
  }

  Future<void> _onAddItem(CartAddItem event, Emitter<CartState> emit) async {
    cartRepository.addItem(
        CartItem(product: event.product, quantity: event.quantity));
    _emitUpdatedState(emit);
    try {
      await cartRepository.syncCart();
    } catch (_) {
      // Optimistic update - cart is already updated locally
    }
  }

  Future<void> _onRemoveItem(
      CartRemoveItem event, Emitter<CartState> emit) async {
    cartRepository.removeItem(event.productId);
    _emitUpdatedState(emit);
    try {
      await cartRepository.syncCart();
    } catch (_) {}
  }

  Future<void> _onUpdateQuantity(
      CartUpdateQuantity event, Emitter<CartState> emit) async {
    cartRepository.updateQuantity(event.productId, event.quantity);
    _emitUpdatedState(emit);
    try {
      await cartRepository.syncCart();
    } catch (_) {}
  }

  Future<void> _onCheckout(
      CartCheckout event, Emitter<CartState> emit) async {
    emit(state.copyWith(isLoading: true));
    try {
      await cartRepository.checkout();
      emit(const CartState(checkoutSuccess: true));
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: 'Checkout failed'));
    }
  }

  Future<void> _onClear(CartClear event, Emitter<CartState> emit) async {
    cartRepository.clear();
    emit(const CartState());
  }
}
