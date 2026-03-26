import '../entities/cart_item.dart';

abstract class CartRepository {
  List<CartItem> get items;
  int get totalItems;
  int get totalPrice;
  void addItem(CartItem item);
  void removeItem(int productId);
  void updateQuantity(int productId, int quantity);
  void clear();
  Future<void> syncCart();
  Future<void> checkout();
}
