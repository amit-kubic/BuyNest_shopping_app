import '../../product_model.dart';

class ProductDetailController {
  Product product;

  ProductDetailController(this.product);

  Product getProduct() {
    return product;
  }
}
