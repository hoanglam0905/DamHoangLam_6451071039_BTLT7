import 'package:flutter/material.dart';
import '../../controllers/user_controller.dart';

class SearchProductScreen extends StatefulWidget {
  const SearchProductScreen({super.key});

  @override
  State<SearchProductScreen> createState() => _SearchProductScreenState();
}

class _SearchProductScreenState extends State<SearchProductScreen> {
  final controller = ProductController();
  List products = [];
  List filtered = [];

  bool isLoading = false;

  void fetch() async {
    setState(() => isLoading = true);

    try {
      final data = await controller.getProducts();
      products = data;
      filtered = data;
    } catch (e) {
      print(e);
    }

    setState(() => isLoading = false);
  }

  void search(String keyword) {
    setState(() {
      filtered = products
          .where((p) =>
              p['title'].toLowerCase().contains(keyword.toLowerCase()))
          .toList();
    });
  }

  @override
  void initState() {
    super.initState();
    fetch();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Search Product - 6451071039")),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(10),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Search...",
                border: OutlineInputBorder(),
              ),
              onChanged: search,
            ),
          ),
          Expanded(
            child: isLoading
                ? Center(child: CircularProgressIndicator())
                : ListView.builder(
                    itemCount: filtered.length,
                    itemBuilder: (context, index) {
                      return ListTile(
                        title: Text(filtered[index]['title']),
                        subtitle:
                            Text("\$${filtered[index]['price']}"),
                      );
                    },
                  ),
          )
        ],
      ),
    );
  }
}