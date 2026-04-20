import 'package:flutter/material.dart';
import '../../controllers/product_controller.dart';
import '../../data/models/product_model.dart';

class ProductDetailScreen extends StatelessWidget {
  final ProductController controller = ProductController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Product Detail - 6451071039")),
      body: FutureBuilder<Product>(
        future: controller.getProduct(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text("Error loading product"));
          }

          final product = snapshot.data!;

          return Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(product.title, style: TextStyle(fontSize: 20)),
                SizedBox(height: 10),
                Text("\$${product.price}"),
                SizedBox(height: 10),
                Text(product.description),
              ],
            ),
          );
        },
      ),
    );
  }
}