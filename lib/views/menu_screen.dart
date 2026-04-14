import 'package:flutter/material.dart';
import 'bai1_user/user_list_screen.dart';
import 'bai2_product/product_detail_screen.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Chọn bài"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // BÀI 1
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 60),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => UserListScreen(),
                  ),
                );
              },
              child: const Text("Bài 1: User List"),
            ),

            const SizedBox(height: 20),

            // BÀI 2
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 60),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ProductDetailScreen(),
                  ),
                );
              },
              child: const Text("Bài 2: Product Detail"),
            ),
          ],
        ),
      ),
    );
  }
}