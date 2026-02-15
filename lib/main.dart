import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'product_model.dart';
import 'product_detail.dart';
import 'cart_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {

  int currentIndex = 0;
  List<Product> cart = [];

  // 🔹 Fetch Products
  Future<List<Product>> fetchProducts() async {
    final response =
    await http.get(Uri.parse('https://fakestoreapi.com/products'));

    List data = json.decode(response.body);
    return data.map((e) => Product.fromJson(e)).toList();
  }

  // 🔹 Add To Cart
  void addToCart(Product product) {
    setState(() {
      final index =
      cart.indexWhere((item) => item.id == product.id);

      if (index >= 0) {
        cart[index].quantity++;
      } else {
        cart.add(product);
      }
    });
  }

  // 🔹 Cart Count
  int getCartCount() {
    int total = 0;
    for (var item in cart) {
      total += item.quantity;
    }
    return total;
  }

  // 🔹 Category Widget
  Widget categoryItem(IconData icon, String title) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.grey.shade200,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, size: 28, color: Colors.blue),
        ),
        const SizedBox(height: 5),
        Text(title),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(

        // 🔹 APP BAR
        appBar: AppBar(
          title: const Text("Shop App"),
          backgroundColor: Colors.blue,
          centerTitle: true,
          leading: const Icon(Icons.menu),
          actions: [

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 10),
              child: Icon(Icons.search),
            ),

            Stack(
              children: [
                IconButton(
                  icon: const Icon(Icons.shopping_cart),
                  onPressed: () {
                    setState(() {
                      currentIndex = 1;
                    });
                  },
                ),
                if (getCartCount() > 0)
                  Positioned(
                    right: 5,
                    top: 5,
                    child: CircleAvatar(
                      radius: 8,
                      backgroundColor: Colors.red,
                      child: Text(
                        getCartCount().toString(),
                        style: const TextStyle(
                            fontSize: 10,
                            color: Colors.white),
                      ),
                    ),
                  ),
              ],
            )
          ],
        ),

        // 🔹 BODY
        body: currentIndex == 0
            ? FutureBuilder<List<Product>>(
          future: fetchProducts(),
          builder: (context, snapshot) {

            if (!snapshot.hasData) {
              return const Center(
                  child: CircularProgressIndicator());
            }

            final products = snapshot.data!;

            return SingleChildScrollView(
              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [

                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: ClipRRect(
                      borderRadius:
                      BorderRadius.circular(12),
                      child: Image.asset(
                        "assets/images/offer.png",
                        height: 250,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                  // 🔥 CATEGORY SECTION
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8),
                    child: Row(
                      mainAxisAlignment:
                      MainAxisAlignment
                          .spaceEvenly,
                      children: [
                        Image.asset("assets/images/cloths.png" ,width: 80,),
                        Image.asset("assets/images/shoes.png",width: 80,),
                        Image.asset("assets/images/elect.png",width: 80,),
                        Image.asset("assets/images/beauty.png",width: 80,)

                      ],
                    ),
                  ),

                  const SizedBox(height: 15),

                  GridView.builder(
                    shrinkWrap: true,
                    physics:
                    const NeverScrollableScrollPhysics(),
                    padding:
                    const EdgeInsets.all(10),
                    gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                      childAspectRatio: 0.75,
                    ),
                    itemCount: products.length,
                    itemBuilder:
                        (context, index) {

                      final product =
                      products[index];

                      return GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  ProductDetail(
                                    product:
                                    product,
                                    onAddToCart:
                                    addToCart,
                                  ),
                            ),
                          );
                        },
                        child: Card(
                          shape:
                          RoundedRectangleBorder(
                            borderRadius:
                            BorderRadius
                                .circular(
                                12),
                          ),
                          elevation: 3,
                          child: Column(
                            children: [

                              Expanded(
                                child: Padding(
                                  padding:
                                  const EdgeInsets
                                      .all(
                                      8),
                                  child:
                                  Image.network(
                                    product
                                        .image,
                                    fit: BoxFit
                                        .contain,
                                  ),
                                ),
                              ),

                              Padding(
                                padding:
                                const EdgeInsets
                                    .all(6),
                                child:
                                Column(
                                  children: [
                                    Text(
                                      product
                                          .title,
                                      maxLines:
                                      1,
                                      overflow:
                                      TextOverflow
                                          .ellipsis,
                                    ),
                                    const SizedBox(
                                        height:
                                        4),
                                    Text(
                                      "\$${product.price}",
                                      style:
                                      const TextStyle(
                                        color:
                                        Colors
                                            .blue,
                                        fontWeight:
                                        FontWeight
                                            .bold,
                                      ),
                                    ),
                                  ],
                                ),
                              )
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            );
          },
        )
            : CartPage(cartItems: cart),

        // 🔹 BOTTOM NAVIGATION
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: currentIndex,
          onTap: (index) {
            setState(() {
              currentIndex = index;
            });
          },
          items: const [
            BottomNavigationBarItem(
                icon: Icon(Icons.home),
                label: "Home"),
            BottomNavigationBarItem(
                icon: Icon(Icons.shopping_cart),
                label: "Cart"),
          ],
        ),
      ),
    );
  }
}
