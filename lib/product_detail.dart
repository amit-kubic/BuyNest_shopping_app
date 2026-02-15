import 'package:flutter/material.dart';
import 'product_model.dart';

class ProductDetail extends StatelessWidget {
  final Product product;
  final Function(Product) onAddToCart;

  const ProductDetail({
    super.key,
    required this.product,
    required this.onAddToCart,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Product Detail")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            Image.network(product.image, height: 200),

            const SizedBox(height: 20),

            Text(product.title,
                style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold)),

            const SizedBox(height: 10),

            Text("\$${product.price}",
                style: const TextStyle(
                    fontSize: 16,
                    color: Colors.blue)),

            const SizedBox(height: 20),

            Text(product.description),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  onAddToCart(product);
                  Navigator.pop(context);
                },
                child: const Text("Add to Cart"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
