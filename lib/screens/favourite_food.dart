import 'package:flutter/material.dart';
import 'package:Foododerapp/theme/tokens.dart';
import 'favourite_drink.dart';

class FavouriteFoodPage extends StatefulWidget {
  const FavouriteFoodPage({super.key});

  @override
  State<FavouriteFoodPage> createState() => _FavouriteFoodPageState();
}

class _FavouriteFoodPageState extends State<FavouriteFoodPage> {

  int selected = -1;

  List foods = [
    "Fast Food",
    "Healthy & Vegan",
    "Rice & Noodles",
    "Desserts & Bakery"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Favourite Food"), centerTitle: true),

      body: Column(
        children: [

          ...List.generate(foods.length, (i) {
            return GestureDetector(
              onTap: () => setState(() => selected = i),
              child: Container(
                margin: const EdgeInsets.all(8),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: selected == i ? orangered200 : Colors.grey[200],
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(child: Text(foods[i])),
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
                MaterialPageRoute(builder: (_) => const FavouriteDrinkPage()),
              );
            },
            child: const Text("Next"),
          ),
        ],
      ),
    );
  }
}