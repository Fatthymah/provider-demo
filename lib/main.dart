import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'item.dart';
import 'item_list.dart';
import 'itme_data.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      // providing the ItemData model to the widget tree
      create:(context) => ItemData(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home:Home(), // set the home widget as the initial screen
      ),
    );
  }
}

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Provider Demo'),
        backgroundColor: Colors.pinkAccent,
        foregroundColor: Colors.white,
      ),
      body: ItemList(), // display the list of items
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.pinkAccent,
        foregroundColor: Colors.white,
        onPressed: () {
          // opens a dialog to add a new item
          showDialog(
              context: context,
              builder: (context) {
                String item = ''; // variable to store the entered item name
                return AlertDialog(
                  title: const Text('Add Item'),
                  content: TextField(
                    onChanged: (value) {
                      item = value;
                    },
                    decoration: const InputDecoration(
                        hintText: 'Enter item name'),
                  ),
                  actions: [
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.pinkAccent,
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () {
                        if (item.isNotEmpty) {
                          // Adds the item to the list if the input is not empty
                          Provider.of<ItemData>(context, listen: false).addItem(Item(item: item));
                          Navigator.pop(context); // Closes the dialog
                        }
                      },
                      child: const Text('Add'),
                    ),
                  ],
                );
              }
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}




