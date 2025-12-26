import 'package:flutter/material.dart';
import '/models/grocery.dart';
import 'grocery_tile.dart';

class GrocerySearchTab extends StatefulWidget {
  const GrocerySearchTab({super.key, required this.items});

  final List<Grocery> items;

  @override
  State<GrocerySearchTab> createState() => _GrocerySearchTabState();
}

class _GrocerySearchTabState extends State<GrocerySearchTab> {
  String search = '';

  @override
  Widget build(BuildContext context) {
    List<Grocery> filteredItems = [];
    String lowerSearch = search.toLowerCase();
    if (search.isEmpty) {
      filteredItems = widget.items;
    } else {
      for (var item in widget.items) {
        if (item.name.toLowerCase().contains(lowerSearch)) {
          filteredItems.add(item);
        }
      }
    }
    return Column(
      children: [
        TextField(
          onChanged: (value) {
            setState(() {
              search = value;
            });
          },
        ),
        Expanded(
          child: filteredItems.isEmpty
              ? const Center(child: Text('No matching items'))
              : ListView.builder(
                  itemCount: filteredItems.length,
                  itemBuilder: (context, index) {
                    return GroceryTile(grocery: filteredItems[index]);
                  },
                ),
        ),
      ],
    );
  }
}
