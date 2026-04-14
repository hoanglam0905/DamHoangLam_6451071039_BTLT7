import '../models/product_model.dart';
import '../services/product_api_service.dart';

class ProductRepository {
  Future<Product> fetchProduct() async {
    final data = await ApiService.getProduct();
    return Product.fromJson(data);
  }
}