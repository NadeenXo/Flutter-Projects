import 'package:flutter/material.dart';

class ImageTask extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Column(
          children: [
            Image.asset('assets/imgs/bk.jpg', height: 300),
            Container(
                margin: EdgeInsets.all(20),
                child: Row(children: [
                  CircleAvatar(
                    radius: 48, // Image radius
                    backgroundImage: AssetImage(
                      'assets/imgs/bk.jpg',
                    ),
                  ),
                  SizedBox(width: 20),
                  Text(
                    "Instructor",
                    style: TextStyle(
                      fontSize: 24,
                    ),
                  ),
                ])),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.0),
              child: Text(
                  "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in reprehenderit in voluptate",
                  style: TextStyle(fontSize: 20)),
            ),
            Spacer(), // Pushes the Container to the bottom
            Container(
              color: Colors.deepPurpleAccent,
              padding: EdgeInsets.symmetric(vertical: 20, horizontal: 30),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Icon(
                    Icons.favorite_border,
                    color: Colors.white,
                    size: 30,
                  ),
                  Icon(
                    Icons.message,
                    color: Colors.white,
                    size: 30,
                  ),
                  Icon(
                    Icons.share,
                    color: Colors.white,
                    size: 30,
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
