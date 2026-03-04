import 'package:flutter/material.dart';
import '../controller/cart_controller.dart';

class CartPage extends StatefulWidget {
  final CartController cartController;

  const CartPage({super.key, required this.cartController});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  @override
  Widget build(BuildContext context) {
    final cartItems = widget.cartController.cartItems;

    if (cartItems.isEmpty) {
      return const Center(
        child: Text("Your Cart is Empty", style: TextStyle(fontSize: 18)),
      );
    }

    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            itemCount: cartItems.length,
            itemBuilder: (context, index) {
              final cartItem = cartItems[index];

              return Card(
                margin: const EdgeInsets.all(8),
                child: ListTile(
                  leading: Image.network(
                    cartItem.product.image,
                    width: 50,
                    height: 50,
                  ),
                  title: Text(cartItem.product.title),
                  subtitle: Text(
                    "\$${cartItem.product.price} x ${cartItem.quantity}",
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.remove),
                        onPressed: () {
                          setState(() {
                            widget.cartController.decreaseQuantity(index);
                          });
                        },
                      ),

                      Text(cartItem.quantity.toString()),

                      IconButton(
                        icon: const Icon(Icons.add),
                        onPressed: () {
                          setState(() {
                            widget.cartController.increaseQuantity(index);
                          });
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),

        // ✅ TOTAL PRICE SECTION
        Container(
          padding: const EdgeInsets.all(16),
          color: Colors.blueAccent,
          child: Column(
            children: [
              // Total Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Total:",
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                  Text(
                    "\$${widget.cartController.getTotalPrice().toStringAsFixed(2)}",
                    style: const TextStyle(color: Colors.white, fontSize: 18),
                  ),
                ],
              ),

              const SizedBox(height: 10),

              // Checkout Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    // Clear cart (optional)
                    widget.cartController.cartItems.clear();

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Order Placed Successfully "),
                      ),
                    );

                    setState(() {});
                  },
                  child: const Text("Checkout"),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
