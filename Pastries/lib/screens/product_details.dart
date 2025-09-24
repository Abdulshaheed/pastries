import 'package:flutter/material.dart';
import '../cart_manager.dart';

class ProductDetailsScreen extends StatefulWidget {
  final Map<String, dynamic> product;

  const ProductDetailsScreen({super.key, required this.product});

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  int quantity = 1;
  String selectedSize = "S";

  @override
  Widget build(BuildContext context) {
    const yellow = Color(0xFFFBCD17);
    const black = Color(0xFF202020);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Product Details", style: TextStyle(color: black)),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Container(
        color: Colors.white,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Product Image
              SizedBox(
                height: 220,
                child: PageView(
                  children: [
                    Image.asset(widget.product["image"], fit: BoxFit.cover),
                    Image.asset(widget.product["image"], fit: BoxFit.cover),
                  ],
                ),
              ),

              // Product Name, Price, Quantity
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(widget.product["name"],
                            style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: black)),
                        const SizedBox(height: 4),
                        Text("\$${widget.product["price"].toStringAsFixed(2)}",
                            style: const TextStyle(fontSize: 18, color: black)),
                      ],
                    ),
                    Row(
                      children: [
                        IconButton(
                          icon: const Icon(Icons.add_circle, color: yellow),
                          onPressed: () {
                            setState(() {
                              quantity++;
                            });
                          },
                        ),
                        Text("$quantity",
                            style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: black)),
                        IconButton(
                          icon: const Icon(Icons.remove_circle, color: yellow),
                          onPressed: () {
                            if (quantity > 1) {
                              setState(() {
                                quantity--;
                              });
                            }
                          },
                        ),
                      ],
                    )
                  ],
                ),
              ),

              // Description
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.0),
                child: Text("Description",
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: black)),
              ),
              Padding(
                padding:
                const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                child: Text(
                  widget.product["desc"] ??
                      "A delicious pastry freshly baked with love.",
                  style: const TextStyle(fontSize: 14, color: black, height: 1.5),
                ),
              ),

              // Select Size
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.0),
                child: Text("Select Size",
                    style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: black)),
              ),
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: Row(
                  children: ["S", "M", "L", "XL"].map((size) {
                    bool isSelected = selectedSize == size;
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedSize = size;
                        });
                      },
                      child: Container(
                        margin: const EdgeInsets.only(right: 8),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 10),
                        decoration: BoxDecoration(
                          color: isSelected ? yellow : Colors.white,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: black),
                        ),
                        child: Text(size,
                            style: const TextStyle(
                                fontWeight: FontWeight.bold, color: black)),
                      ),
                    );
                  }).toList(),
                ),
              ),

              const SizedBox(height: 80),
            ],
          ),
        ),
      ),

      // Bottom Add to Cart Button
      bottomNavigationBar: SizedBox(
        height: 60,
        child: ElevatedButton.icon(
          style: ElevatedButton.styleFrom(
            backgroundColor: yellow,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.zero,
            ),
          ),
          onPressed: () {
            CartManager().addToCart({
              "name": widget.product["name"],
              "price": widget.product["price"],
              "image": widget.product["image"],
              "qty": quantity,
              "size": selectedSize,
            });

            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text("${widget.product["name"]} added to cart")),
            );
          },
          icon: const Icon(Icons.shopping_cart, color: black),
          label: const Text("Add to cart",
              style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: black)),
        ),
      ),
    );
  }
}
