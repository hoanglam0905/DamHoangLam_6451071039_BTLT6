import 'package:flutter/material.dart';
import '../../models/bai4/product.dart';
import 'detail_screen.dart';

class HomeScreen extends StatelessWidget {
  final List<Product> products = [
    Product(name: "Laptop", price: 1500),
    Product(name: "Phone", price: 800),
    Product(name: "Headphone", price: 200),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Product List")),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final p = products[index];

          return Card(
            child: ListTile(
              title: Text(p.name),
              subtitle: Text("\$${p.price}"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DetailScreen(product: p),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}