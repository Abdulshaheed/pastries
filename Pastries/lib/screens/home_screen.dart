import 'package:flutter/material.dart';
import 'cart_screen.dart';
import 'product_details.dart';
import '../cart_manager.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Map<String, dynamic>> allProducts = [
    {"name": "Deepthi Clicks", "category": "Pastry", "price": 3.53, "image": "images/pastry2.jpg"},
    {"name": "Cornrish Pie", "category": "Cornrish Pie", "price": 4.20, "image": "images/pastry3.jpg"},
    {"name": "Flat White", "category": "Cake", "price": 5.00, "image": "images/pastry5.jpg"},
    {"name": "Chocolate Cake", "category": "Cake", "price": 6.75, "image": "images/pastry6.jpg"},
  ];

  String selectedCategory = "All";

  @override
  Widget build(BuildContext context) {
    const yellow = Color(0xFFFBCD17);
    const black = Color(0xFF202020);

    // Filter products by category
    List<Map<String, dynamic>> filteredProducts = selectedCategory == "All"
        ? allProducts
        : allProducts.where((p) => p["category"] == selectedCategory).toList();

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top Bar
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text("Hello Emily!",
                            style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: black)),
                        SizedBox(height: 4),
                        Row(
                          children: [
                            Icon(Icons.location_on, size: 16, color: black),
                            SizedBox(width: 4),
                            Text("Jacksonville",
                                style: TextStyle(fontSize: 14, color: black)),
                          ],
                        )
                      ],
                    ),
                    const CircleAvatar(
                      radius: 20,
                      backgroundImage: AssetImage("images/profile.png"),
                    )
                  ],
                ),

                const SizedBox(height: 20),

                // Search Bar
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.grey.shade300),
                        ),
                        child: const TextField(
                          decoration: InputDecoration(
                              icon: Icon(Icons.search, color: black),
                              border: InputBorder.none,
                              hintText: "Search"),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: yellow,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(Icons.filter_list, color: black),
                    )
                  ],
                ),

                const SizedBox(height: 20),

                Container(
                  height: 140,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    image: const DecorationImage(
                      image: AssetImage("images/pastry1.jpg"),
                      fit: BoxFit.cover,
                    ),
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      color: Colors.black.withOpacity(0.4),
                    ),
                    child: const Center(
                      child: Text(
                        "Buy 3, Get 1 FREE!\nMore pastries, more joy!",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // Categories
                const Text("Categories",
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: black)),
                const SizedBox(height: 12),
                SizedBox(
                  height: 40,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      _categoryChip("All"),
                      _categoryChip("Cornrish Pie"),
                      _categoryChip("Pastry"),
                      _categoryChip("Cake"),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // Popular Pastries
                const Text("Popular Pastries",
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: black)),
                const SizedBox(height: 12),
                GridView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 0.75,
                  ),
                  itemCount: filteredProducts.length,
                  itemBuilder: (context, index) {
                    final product = filteredProducts[index];
                    return _productCard(product, context);
                  },
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: yellow,
        unselectedItemColor: black,
        currentIndex: 0,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.favorite_border), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart_outlined), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.notifications_outlined), label: ""),
        ],
        onTap: (index) {
          if (index == 2) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => CartScreen()),
            );
          }
        },
      ),
    );
  }

  Widget _categoryChip(String label) {
    const black = Color(0xFF202020);
    const yellow = Color(0xFFFBCD17);

    final isSelected = selectedCategory == label;
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedCategory = label;
        });
      },
      child: Container(
        margin: const EdgeInsets.only(right: 8),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? yellow : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Text(label,
            style: const TextStyle(
                color: black, fontWeight: FontWeight.w500, fontSize: 14)),
      ),
    );
  }

  Widget _productCard(Map<String, dynamic> product, BuildContext context) {
    const yellow = Color(0xFFFBCD17);
    const black = Color(0xFF202020);

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ProductDetailsScreen(product: product),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(12), topRight: Radius.circular(12)),
                child: Image.asset(product["image"],
                    width: double.infinity, fit: BoxFit.cover),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(product["name"],
                      style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                          color: black)),
                  Text(product["category"],
                      style: const TextStyle(fontSize: 12, color: black)),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("\$${product["price"].toStringAsFixed(2)}",
                          style: const TextStyle(
                              fontWeight: FontWeight.bold, color: black)),
                      IconButton(
                        icon: const Icon(Icons.add_circle, color: yellow),
                        onPressed: () {
                          // Quick add to cart
                          CartManager().addToCart({
                            "name": product["name"],
                            "price": product["price"],
                            "image": product["image"],
                            "qty": 1
                          });
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("${product["name"]} added to cart")),
                          );
                        },
                      )
                    ],
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
