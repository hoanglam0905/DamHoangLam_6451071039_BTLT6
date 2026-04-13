import 'package:flutter/material.dart';
import '../../models/bai4/product.dart';

class DetailScreen extends StatelessWidget {
  final Product product;

  DetailScreen({required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Product Detail - 6451071039")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              product.name,
              style: TextStyle(fontSize: 24),
            ),
            SizedBox(height: 10),
            Text(
              "\$${product.price}",
              style: TextStyle(fontSize: 20),
            ),
          ],
        ),
      ),
    );
  }
}