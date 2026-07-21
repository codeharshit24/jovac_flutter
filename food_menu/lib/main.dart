import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class FoodItem {
  final IconData icon;
  final String name;
  final String price;
  bool added;

  FoodItem({
    required this.icon,
    required this.name,
    required this.price,
    this.added = false,
  });
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: FoodMenu(),
    );
  }
}

class FoodMenu extends StatefulWidget {
  const FoodMenu({super.key});

  @override
  State<FoodMenu> createState() => _FoodMenuState();
}

class _FoodMenuState extends State<FoodMenu> {
  final List<FoodItem> foodItems = [
    FoodItem(icon: Icons.lunch_dining, name: "Cheese Burger", price: "₹149"),
    FoodItem(icon: Icons.local_pizza, name: "Veg Pizza", price: "₹199"),
    FoodItem(icon: Icons.ramen_dining, name: "Pasta", price: "₹179"),
    FoodItem(icon: Icons.breakfast_dining, name: "Sandwich", price: "₹99"),
    FoodItem(icon: Icons.local_drink, name: "Cold Drink", price: "₹49"),
    FoodItem(icon: Icons.icecream, name: "Ice Cream", price: "₹69"),
    FoodItem(icon: Icons.cake, name: "Chocolate Cake", price: "₹149"),
  ];

  int cartCount = 0;

  void addToCart(int index) {
    if (!foodItems[index].added) {
      setState(() {
        foodItems[index].added = true;
        cartCount++;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("${foodItems[index].name} added to cart"),
          duration: const Duration(seconds: 2),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("${foodItems[index].name} is already in the cart"),
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Food Menu ($cartCount)"),
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8),
        child: ListView.builder(
          itemCount: foodItems.length,
          itemBuilder: (context, index) {
            return Card(
              elevation: 5,
              margin: const EdgeInsets.symmetric(vertical: 6),
              child: ListTile(
                leading: Icon(
                  foodItems[index].icon,
                  size: 45,
                  color: Colors.orange,
                ),
                title: Text(
                  foodItems[index].name,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                subtitle: Text(
                  foodItems[index].price,
                  style: const TextStyle(fontSize: 18),
                ),
                trailing: IconButton(
                  icon: Icon(
                    foodItems[index].added
                        ? Icons.check_circle
                        : Icons.shopping_cart,
                    color: foodItems[index].added ? Colors.blue : Colors.green,
                    size: 30,
                  ),
                  onPressed: () => addToCart(index),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
