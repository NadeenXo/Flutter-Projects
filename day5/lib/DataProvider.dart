import 'package:flutter/material.dart';
import 'models/Item.dart';

class DataProvider extends ChangeNotifier{
  List<Item> categoryList = [
    Item(color: Colors.red, name: 'title 1'),
    Item(color: Colors.orange, name: 'title 2'),
    Item(color: Colors.yellow, name: 'title 3'),
    Item(
      color: Colors.green,
      name: 'title 4',
    ),
    Item(color: Colors.lightBlue, name: 'title 5'),
    Item(color: Colors.blue, name: 'title 6'),
    Item(color: Colors.purple, name: 'title 7'),
    Item(color: Colors.deepPurple, name: 'title 8')
  ];
  List<Item> addedList=[];
  double totalPrice=0;
  addItemCard(int index){
    addedList.add(categoryList[index]);
    categoryList[index].isAdded=true;
    totalPrice+=categoryList[index].price;
    notifyListeners();
  }
  removeItem(Item item){
   addedList.remove(item) ;
  }
}