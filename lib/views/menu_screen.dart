import 'package:flutter/material.dart';
import 'bai1_user/user_list_screen.dart';
import 'bai2_product/product_detail_screen.dart';
import 'bai3/create_post_screen.dart';
import 'bai4/update_user_screen.dart';
import 'bai5/task_list_screen.dart';
import 'bai6/search_product_screen.dart';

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
          
            // BÀI 3
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 60),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => CreatePostScreen(),
                  ),
                );
              },
              child: const Text("Bài 3: Create Post"),
            ),
          
            // BÀI 4
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 60),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => UpdateUserScreen(),
                  ),
                );
              },
              child: const Text("Bài 4: Update User"),
            ),
            // BÀI 5
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 60),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => TaskListScreen(),
                  ),
                );
              },
              child: const Text("Bài 5: Task List"),
            ),

            // BÀI 6
             ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 60),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => SearchProductScreen(),
                  ),
                );
              },
              child: const Text("Bài 6: Search Product"),
            ),
          ],
        ),
      ),
    );
  }
}