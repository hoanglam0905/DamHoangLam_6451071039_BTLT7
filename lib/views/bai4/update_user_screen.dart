import 'package:flutter/material.dart';
import '../../controllers/user_controller.dart';

class UpdateUserScreen extends StatefulWidget {
  const UpdateUserScreen({super.key});

  @override
  State<UpdateUserScreen> createState() => _UpdateUserScreenState();
}

class _UpdateUserScreenState extends State<UpdateUserScreen> {
  final nameController = TextEditingController(text: "Leanne Graham");
  final emailController = TextEditingController(text: "leanne@gmail.com");

  final controller = UserUpdateController();
  bool isLoading = false;

  void update() async {
    setState(() => isLoading = true);

    try {
      final res = await controller.updateUser(
        nameController.text,
        emailController.text,
      );

      print(res);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Update successful")),
      );
    } catch (e) {
      print(e);
    }

    setState(() => isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Update User - 6451071039")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(labelText: "Name"),
            ),
            SizedBox(height: 10),
            TextField(
              controller: emailController,
              decoration: InputDecoration(labelText: "Email"),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: isLoading ? null : update,
              child: isLoading
                  ? CircularProgressIndicator()
                  : Text("Update"),
            )
          ],
        ),
      ),
    );
  }
}