
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:shopping_cart_getx/models/product_model.dart';

class CartController extends GetxController {
  var cartItems = <Product, int>{}.obs;
  final storage = GetStorage();

  @override
  void onInit() {
    loadCart();
    super.onInit();
  }

  void addToCart(Product product) {
    if (cartItems.containsKey(product)) {
      cartItems[product] = cartItems[product]! + 1;
    } else {
      cartItems[product] = 1;
    }
    saveCart();
  }

  void removeFromCart(Product product) {
    if (cartItems.containsKey(product)) {
      if (cartItems[product]! > 1) {
        cartItems[product] = cartItems[product]! - 1;
      } else {
        cartItems.remove(product);
      }
      saveCart();
    }
  }

  void deleteFromCart(Product product) {
    cartItems.remove(product);
    saveCart();
  }

  double get totalPrice => cartItems.entries
      .map((e) => e.key.price * e.value)
      .fold(0, (p, e) => p + e);

  void saveCart() {
    storage.write("cart", cartItems.map((k, v) => MapEntry(k.id.toString(), v)));
  }

  void loadCart() {
    Map<String, dynamic>? savedData = storage.read("cart");
    if (savedData != null) {
      // API dan productlarni olish kerak bo‘ladi
    }
  }
}
