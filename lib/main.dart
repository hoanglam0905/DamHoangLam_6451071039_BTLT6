import 'package:flutter/material.dart';
import 'views/bai1/home_screen.dart' as bai1;
import 'views/bai2/home_screen.dart' as bai2;
import 'views/bai3/home_screen.dart' as bai3;
import 'views/bai1/about_screen.dart';
import 'views/bai2/profile_screen.dart';
import 'views/bai3/settings_screen.dart';
import 'views/bai4/home_screen.dart' as bai4;
import 'views/bai5/home_screen.dart' as bai5;

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Navigation Demo',
      initialRoute: '/',
      routes: {
        '/': (context) => MenuScreen(),
        '/bai1': (context) => bai1.HomeScreen(),
        '/about': (context) => AboutScreen(),
        '/bai2': (context) => bai2.HomeScreen(),
        '/profile': (context) => ProfileScreen(),
        '/bai3': (context) => bai3.HomeScreen(),
        '/settings': (context) => SettingsScreen(),
        '/bai4': (context) => bai4.HomeScreen(),
        '/bai5': (context) => bai5.HomeScreen(),
      },
    );
  }
}

class MenuScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Chọn bài')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              child: Text("Bài 1"),
              onPressed: () {
                Navigator.pushNamed(context, '/bai1');
              },
            ),
            ElevatedButton(
              child: Text("Bài 2"),
              onPressed: () {
                Navigator.pushNamed(context, '/bai2');
              },
            ),
            ElevatedButton(
              child: Text("Bài 3"),
              onPressed: () {
                Navigator.pushNamed(context, '/bai3');
              },
            ),
            ElevatedButton(
              child: Text("Bài 4"),
              onPressed: () {
                Navigator.pushNamed(context, '/bai4');
              },
            ),
            ElevatedButton(
              child: Text("Bài 5"),
              onPressed: () {
                Navigator.pushNamed(context, '/bai5');
              },
            ),
          ],
        ),
      ),
    );
  }
}
