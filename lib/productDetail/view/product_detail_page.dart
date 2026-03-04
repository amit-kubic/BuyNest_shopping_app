import 'package:flutter/material.dart';
import '../../product_model.dart';
import '../../cart/controller/cart_controller.dart';

class ProductDetailPage extends StatefulWidget {
  final Product product;
  final CartController cartController;

  const ProductDetailPage({
    super.key,
    required this.product,
    required this.cartController,
  });

  @override
  State<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  @override
  Widget build(BuildContext context) {
    int index = widget.cartController.cartItems.indexWhere(
      (item) => item.product.id == widget.product.id,
    );

    return Scaffold(
      appBar: AppBar(title: const Text("Product Detail")),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Image.network(widget.product.image, height: 250),

              const SizedBox(height: 15),

              Text(
                widget.product.title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              Text(
                "\$${widget.product.price}",
                style: const TextStyle(fontSize: 16),
              ),

              const SizedBox(height: 20),
              Text(widget.product.description, textAlign: TextAlign.center),

              const SizedBox(height: 10),

              Text(
                "⭐ ${widget.product.rating} (${widget.product.ratingCount} reviews)",
              ),

              index == -1
                  ? ElevatedButton(
                      onPressed: () {
                        setState(() {
                          widget.cartController.addToCart(widget.product);
                        });

                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("Added to Cart")),
                        );
                      },
                      child: const Text("Add to Cart"),
                    )
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.remove),
                          onPressed: () {
                            setState(() {
                              widget.cartController.decreaseQuantity(index);
                            });
                          },
                        ),

                        Text(
                          widget.cartController.cartItems[index].quantity
                              .toString(),
                          style: const TextStyle(fontSize: 18),
                        ),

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
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Continue Shopping"),
            ),
          ),
        ),
      ),
    );
  }
}
