import 'package:challenge_2/ui/groceries/grocery_form.dart';
import 'package:challenge_2/ui/groceries/grocery_list.dart';
import 'package:flutter/material.dart';

class GroceriesDetails extends StatefulWidget {
  const GroceriesDetails({super.key});

  @override
  State<GroceriesDetails> createState() => _GroceriesDetailsState();
}

enum GroceryTap { groceriesTab, searchTap }

class _GroceriesDetailsState extends State<GroceriesDetails> {
  GroceryTap _groceryTap = GroceryTap.groceriesTab;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _groceryTap.index,
        children: [
          GroceryForm(),
          GroceryList(),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _groceryTap.index,
        selectedItemColor: Colors.blue,
        onTap: (index) {
          setState(() {
            _groceryTap = GroceryTap.values[index];
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.local_grocery_store),
            label: 'Groceries',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'Search'
          ),
        ],
      ),
    );
  }
}