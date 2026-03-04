import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../product_model.dart';

class ProductApi {
  Future<List<Product>> fetchProducts() async {
    final response = await http.get(
      Uri.parse('https://fakestoreapi.com/products'),
    );

    List data = json.decode(response.body);
    return data.map((e) => Product.fromJson(e)).toList();
  }
}
