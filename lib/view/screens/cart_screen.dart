import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shopping_cart_getx/controllers/cart_controller.dart';
import 'package:shopping_cart_getx/models/product_model.dart';

class CartScreen extends StatelessWidget {
  final cartController = Get.find<CartController>();

  CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Cart"),
        centerTitle: true,
      ),
      body: Obx(() {
        if (cartController.cartItems.isEmpty) {
          return const Center(child: Text("Your cart is empty"));
        }
        return Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: cartController.cartItems.length,
                itemBuilder: (context, index) {
                  final entry = cartController.cartItems.entries.elementAt(index);
                  Product product = entry.key;
                  int quantity = entry.value;

                  return ListTile(
                    leading: Image.network(product.image, width: 50, height: 50),
                    title: Text(product.title, maxLines: 1, overflow: TextOverflow.ellipsis),
                    subtitle: Text("\$${product.price}"),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.remove),
                          onPressed: () => cartController.removeFromCart(product),
                        ),
                        Text("$quantity"),
                        IconButton(
                          icon: const Icon(Icons.add),
                          onPressed: () => cartController.addToCart(product),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete),
                          onPressed: () => cartController.deleteFromCart(product),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            Container(
              padding: const EdgeInsets.all(16),
              alignment: Alignment.centerRight,
              child: Obx(() => Text(
                    "Total: \$${cartController.totalPrice.toStringAsFixed(2)}",
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  )),
            ),
          ],
        );
      }),
    );
  }
}
