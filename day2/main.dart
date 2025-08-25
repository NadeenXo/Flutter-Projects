import 'package:flutter/material.dart';

void main() {
  // runApp(const MyApp());
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: Page1());
  }
}

class Page1 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: Container(
              color: Colors.purple,
              width: double.infinity, // Take the full width
              child: const Center(
                  child: Text(
                "Do",
                style: TextStyle(color: Colors.white, fontSize: 18),
              )),
            ),
          ),
          Expanded(
            child: Container(
              color: Colors.blue,
              width: double.infinity, // Take the full width
              child: const Center(
                  child: Text(
                "Ri",
                style: TextStyle(color: Colors.white, fontSize: 18),
              )),
            ),
          ),
          Expanded(
            child: Container(
              color: Colors.lightBlue,
              width: double.infinity, // Take the full width
              child: const Center(
                  child: Text(
                "Ma",
                style: TextStyle(color: Colors.white, fontSize: 18),
              )),
            ),
          ),
          Expanded(
            child: Container(
              color: Colors.green,
              width: double.infinity, // Take the full width
              child: const Center(
                  child: Text(
                "Fa",
                style: TextStyle(color: Colors.white, fontSize: 18),
              )),
            ),
          ),
          Expanded(
            child: Container(
              color: Colors.yellow,
              width: double.infinity, // Take the full width
              child: const Center(
                  child: Text(
                "So",
                style: TextStyle(color: Colors.white, fontSize: 18),
              )),
            ),
          ),
          Expanded(
            child: Container(
              color: Colors.orange,
              width: double.infinity, // Take the full width
              child: const Center(
                  child: Text(
                "La",
                style: TextStyle(color: Colors.white, fontSize: 18),
              )),
            ),
          ),
          Expanded(
            child: Container(
              color: Colors.brown,
              width: double.infinity, // Take the full width
              child: const Center(
                  child: Text(
                "Si",
                style: TextStyle(color: Colors.white, fontSize: 18),
              )),
            ),
          ),
          Expanded(
            child: Container(
              color: Colors.pinkAccent,
              width: double.infinity, // Take the full width
              child: const Center(
                  child: Text(
                "Do",
                style: TextStyle(color: Colors.white, fontSize: 18),
              )),
            ),
          ),
        ],
      ),
    );
  }
}
