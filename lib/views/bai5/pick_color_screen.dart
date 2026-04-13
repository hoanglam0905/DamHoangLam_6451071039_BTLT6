import 'package:flutter/material.dart';

class PickColorScreen extends StatelessWidget {
  final List<Color> colors = [
    Colors.red,
    Colors.blue,
    Colors.green,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Choose Color")),
      body: ListView.builder(
        itemCount: colors.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: Container(
              width: 30,
              height: 30,
              color: colors[index],
            ),
            title: Text(colors[index].toString()),
            onTap: () {
              Navigator.pop(context, colors[index]);
            },
          );
        },
      ),
    );
  }
}