import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final username =
        ModalRoute.of(context)?.settings.arguments as String?;

    return Scaffold(
      appBar: AppBar(title: Text("Profile - 6451071039")),
      body: Center(
        child: Text(
          "Hello, $username",
          style: TextStyle(fontSize: 22),
        ),
      ),
    );
  }
}