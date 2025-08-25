import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../DataProvider.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider=Provider.of<DataProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text("Cart"),
      ),
      body: ListView.separated(itemBuilder: (context,i){
        return Text(provider.addedList[i].name);
      }, separatorBuilder: (context,i){
        return const Divider();
      }, itemCount: provider.addedList.length),
    );
  }
}
