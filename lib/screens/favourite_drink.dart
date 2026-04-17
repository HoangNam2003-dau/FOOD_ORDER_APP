import 'package:flutter/material.dart';
import 'package:Foododerapp/theme/tokens.dart';
import 'done_page.dart';

class FavouriteDrinkPage extends StatefulWidget {
  const FavouriteDrinkPage({super.key});

  @override
  State<FavouriteDrinkPage> createState() => _FavouriteDrinkPageState();
}

class _FavouriteDrinkPageState extends State<FavouriteDrinkPage> {

  int selected = -1;

  List drinks = [
    "Coffee",
    "Juice & Smoothies",
    "Fruit Tea",
    "Soft Drinks"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Favourite Drinks"), centerTitle: true),

      body: Column(
        children: [

          ...List.generate(drinks.length, (i) {
            return GestureDetector(
              onTap: () => setState(() => selected = i),
              child: Container(
                margin: const EdgeInsets.all(8),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: selected == i ? orangered200 : Colors.grey[200],
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(child: Text(drinks[i])),
              ),
            );
          }),

          const Spacer(),

          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: orangered200,
              minimumSize: const Size(double.infinity, 50),
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const DonePage()),
              );
            },
            child: const Text("Next"),
          ),
        ],
      ),
    );
  }
}