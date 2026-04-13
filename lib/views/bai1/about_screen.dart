import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("About - 6451071039")),
      body: Center(
        child: Text(
          "About our company",
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}