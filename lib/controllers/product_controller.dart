import '../data/models/product_model.dart';
import '../data/repository/product_repository.dart';

class ProductController {
  final ProductRepository _repo = ProductRepository();

  Future<Product> getProduct() {
    return _repo.fetchProduct();
  }
}