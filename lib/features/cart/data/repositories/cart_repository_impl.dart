import '../../../../core/network/session_manager.dart';
import '../../domain/entities/cart_item.dart';
import '../../domain/repositories/cart_repository.dart';
import '../datasources/cart_remote_datasource.dart';

class CartRepositoryImpl implements CartRepository {
  final CartRemoteDataSource remoteDataSource;
  final SessionManager sessionManager;
  final List<CartItem> _items = [];

  CartRepositoryImpl({
    required this.remoteDataSource,
    required this.sessionManager,
  });

  @override
  List<CartItem> get items => List.unmodifiable(_items);

  @override
  int get totalItems =>
      _items.fold(0, (sum, item) => sum + item.quantity);

  @override
  int get totalPrice =>
      _items.fold(0, (sum, item) => sum + item.totalPrice);

  @override
  void addItem(CartItem item) {
    final index =
        _items.indexWhere((i) => i.product.id == item.product.id);
    if (index >= 0) {
      _items[index] = _items[index]
          .copyWith(quantity: _items[index].quantity + item.quantity);
    } else {
      _items.add(item);
    }
  }

  @override
  void removeItem(int productId) {
    _items.removeWhere((item) => item.product.id == productId);
  }

  @override
  void updateQuantity(int productId, int quantity) {
    final index = _items.indexWhere((i) => i.product.id == productId);
    if (index >= 0) {
      if (quantity <= 0) {
        _items.removeAt(index);
      } else {
        _items[index] = _items[index].copyWith(quantity: quantity);
      }
    }
  }

  @override
  void clear() {
    _items.clear();
  }

  List<Map<String, dynamic>> _cartToJson() {
    return _items
        .map((item) => {'id': item.product.id, 'quantity': item.quantity})
        .toList();
  }

  @override
  Future<void> syncCart() async {
    final sessionId = sessionManager.sessionId;
    if (sessionId == null) return;
    await remoteDataSource.syncCart(
      sessionId: sessionId,
      cartItems: _cartToJson(),
    );
  }

  @override
  Future<void> checkout() async {
    final sessionId = sessionManager.sessionId;
    if (sessionId == null) return;
    await remoteDataSource.checkout(
      sessionId: sessionId,
      cartItems: _cartToJson(),
    );
    clear();
  }
}
