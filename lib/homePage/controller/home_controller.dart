import '../helper/product_api.dart';
import '../../product_model.dart';



class HomeController {
  final ProductApi _api = ProductApi();

  // 👇 STORE ALL PRODUCTS HERE
  List<Product> _allProducts = [];

  // 👇 FETCH PRODUCTS
  Future<List<Product>> getProducts() async {
    _allProducts = await _api.fetchProducts();
    return _allProducts;
  }

  // 👇 FILTER FUNCTION
  List<Product> filterByCategory(String category) {
    return _allProducts
        .where((product) => product.category == category)
        .toList();
  }
}
