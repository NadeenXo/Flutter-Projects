import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:task/DataProvider.dart';
import 'CartPage.dart';

class SimpleShop extends StatelessWidget {
  TextStyle textStyle = const TextStyle(color: Colors.black);

  @override
  Widget build(BuildContext context) {
    final provider=Provider.of<DataProvider>(context,listen:false );
    return Scaffold(
      appBar: AppBar(
        title: Text("Catalog", style: textStyle),
        backgroundColor: Colors.amber,
        centerTitle: true,
        actions: [
          Center(
            child: Consumer<DataProvider>(builder: (context,dataProvider,_){
              return Text("${dataProvider.totalPrice}");
            }),
          ),

          IconButton(
              onPressed: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => CartPage()));
              },
              icon: Icon(Icons.shopping_cart))
        ],
      ),
      body: ListView.separated(
        itemCount: provider.categoryList.length,
        itemBuilder: (context, i) {
          return ListTile(
            title: Text(provider.categoryList[i].name),
            leading: Container(
              color: provider.categoryList[i].color,
              width: 40,
              height: 40,
            ),
            trailing:provider.categoryList[i].isAdded?Icon(Icons.done): TextButton(
              child: Text("add to cart"),
              onPressed: () {
               provider.addItemCard(i);
              },
            ),
          );
        },
        separatorBuilder: (context, i) => SizedBox(
          height: 10,
        ),
      ),
    );
  }
}
