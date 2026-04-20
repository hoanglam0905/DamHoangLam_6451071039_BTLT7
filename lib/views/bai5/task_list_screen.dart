import 'package:flutter/material.dart';
import '../../controllers/user_controller.dart';

class TaskListScreen extends StatefulWidget {
  const TaskListScreen({super.key});

  @override
  State<TaskListScreen> createState() => _TaskListScreenState();
}

class _TaskListScreenState extends State<TaskListScreen> {
  final controller = TaskController();

  List<Map<String, dynamic>> tasks = [
    {"id": 1, "title": "Task 1"},
    {"id": 2, "title": "Task 2"},
    {"id": 3, "title": "Task 3"},
  ];

  void deleteTask(int index) async {
    final id = tasks[index]['id'];

    try {
      await controller.deleteTask(id);

      setState(() {
        tasks.removeAt(index);
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Deleted successfully")),
      );
    } catch (e) {
      print(e);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Task List - 6451071039")),
      body: ListView.builder(
        itemCount: tasks.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(tasks[index]['title']),
            trailing: IconButton(
              icon: Icon(Icons.delete, color: Colors.red),
              onPressed: () => deleteTask(index),
            ),
          );
        },
      ),
    );
  }
}