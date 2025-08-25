import 'package:flutter/material.dart';

class Item {
  String name;
  Color color;
  bool isAdded;
  double price;

  Item(
      {required this.name,
      required this.color,
      this.isAdded = false,
      this.price = 10});
}
