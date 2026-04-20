import 'package:flutter/material.dart';
import '../../controllers/user_controller.dart';

class CreatePostScreen extends StatefulWidget {
  const CreatePostScreen({super.key});

  @override
  State<CreatePostScreen> createState() => _CreatePostScreenState();
}

class _CreatePostScreenState extends State<CreatePostScreen> {
  final titleController = TextEditingController();
  final bodyController = TextEditingController();
  final controller = PostController();

  bool isLoading = false;

  void submit() async {
    setState(() => isLoading = true);

    try {
      final res = await controller.createPost(
        titleController.text,
        bodyController.text,
      );

      print(res);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Post created successfully")),
      );
    } catch (e) {
      print(e);
    }

    setState(() => isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Create Post - 6451071039")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: InputDecoration(labelText: "Title"),
            ),
            SizedBox(height: 10),
            TextField(
              controller: bodyController,
              decoration: InputDecoration(labelText: "Body"),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: isLoading ? null : submit,
              child: isLoading
                  ? CircularProgressIndicator()
                  : Text("Create Post"),
            )
          ],
        ),
      ),
    );
  }
}