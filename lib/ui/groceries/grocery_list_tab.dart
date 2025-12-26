// Widget content = const Center(child: Text('No items added yet.'));

//     if (dummyGroceryItems.isNotEmpty) {
//       //  Display groceries with an Item builder and  LIst Tile
//       content = ListView.builder(
//         itemCount: dummyGroceryItems.length,
//         itemBuilder: (context, index) =>
//             GroceryTile(grocery: dummyGroceryItems[index]),
//       );
//     }


import 'package:flutter/material.dart';
import '/models/grocery.dart';
import 'grocery_tile.dart';

class GroceryListTab extends StatelessWidget {
  const GroceryListTab({super.key, required this.items});

  final List<Grocery> items;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: items.length,
      itemBuilder: (context, index) => 
        GroceryTile(grocery: items[index]),
    );
  }
}