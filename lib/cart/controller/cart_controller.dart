import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../product_model.dart';
import '../model/cart_item.dart';

class CartController {
  final List<CartItem> _cartItems = [];

  List<CartItem> get cartItems => _cartItems;

  Future<void> saveCartToLocal() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> cartJson = _cartItems
        .map((item) => jsonEncode(item.toJson()))
        .toList();
    await prefs.setStringList('cart', cartJson);
  }

  Future<void> loadCartFromLocal() async {
    final prefs = await SharedPreferences.getInstance();
    List<String>? cartJson = prefs.getStringList('cart');

    if (cartJson != null) {
      _cartItems.clear();
      _cartItems.addAll(
        cartJson.map((item) => CartItem.fromJson(jsonDecode(item))).toList(),
      );
    }
  }

  Future<void> addToCart(Product product) async {
    int index = _cartItems.indexWhere((item) => item.product.id == product.id);

    if (index != -1) {
      _cartItems[index].quantity++;
    } else {
      _cartItems.add(CartItem(product: product));
    }

    await saveCartToLocal();
  }

  CartItem? getCartItem(Product product) {
    try {
      return _cartItems.firstWhere((item) => item.product.id == product.id);
    } catch (e) {
      return null;
    }
  }

  void increaseQuantity(int index) {
    _cartItems[index].quantity++;
    saveCartToLocal();
  }

  void decreaseQuantity(int index) {
    if (_cartItems[index].quantity > 1) {
      _cartItems[index].quantity--;
    } else {
      _cartItems.removeAt(index);
    }
    saveCartToLocal();
  }

  int getCartCount() {
    return _cartItems.fold(0, (total, item) => total + item.quantity);
  }

  double getTotalPrice() {
    return _cartItems.fold(
      0.0,
      (total, item) => total + (item.product.price * item.quantity),
    );
  }
}
