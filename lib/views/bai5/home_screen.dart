import 'package:flutter/material.dart';
import 'pick_color_screen.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Color selectedColor = Colors.grey;

  void pickColor() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PickColorScreen(),
      ),
    );

    if (result != null) {
      setState(() {
        selectedColor = result;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Pick Color - 6451071039")),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              height: 150,
              width: 150,
              decoration: BoxDecoration(
                color: selectedColor,
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            SizedBox(height: 10),
            
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: pickColor,
              child: Text("Pick Color"),
            ),
          ],
        ),
      ),
    );
  }
}