import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

class Xylophone extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: SafeArea(
      child: Container(
        child: Center(
          child: Row(children: [
            RightMargin(0, 0, Colors.deepPurple, ["C", "DO", "1"], 'audio/note1.wav'),
            RightMargin(15, 15, Colors.blueAccent, ["D", "RI", "2"], 'audio/note2.wav'),
            RightMargin(30, 30, Colors.blue, ["E", "MI", "3"], 'audio/note3.wav'),
            RightMargin(50, 50, Colors.green, ["F", "FA", "4"], 'audio/note4.wav'),
            RightMargin(65, 65, Colors.orangeAccent, ["G", "So", "5"], 'audio/note5.wav'),
            RightMargin(95, 95, Colors.deepOrangeAccent, ["A", "LA", "6"], 'audio/note6.wav'),
            RightMargin(105, 105, Colors.brown, ["B", "SI", "7"], 'audio/note7.wav'),
            RightMargin(115, 115, Colors.pinkAccent, ["C", "Do", "8"], 'audio/note1.wav'),
          ]),
        ),
      ),
    ));
  }
}

class RightMargin extends StatelessWidget {
  double top;
  double bottom;
  Color color;
  List<String> texts;
  String soundFile;

  RightMargin(this.top, this.bottom, this.color, this.texts, this.soundFile);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        margin: EdgeInsets.only(left: 0, right: 20, top: top, bottom: bottom),
        child: Custom(color, texts, soundFile),
      ),
    );
  }
}

class Custom extends StatelessWidget {
  final Color color;
  final List<String> texts;
  final String soundFile;
  final AudioPlayer player = AudioPlayer();

  Custom(this.color, this.texts, this.soundFile);

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        // final player = AudioCache();
        // player.play('note1.wav');
        playSound(soundFile);
      },
      style: ElevatedButton.styleFrom(
          backgroundColor: color,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
                15), // Adjust this value to make the corners less rounded
          )),
      child: Container(
        child: Column(
          // mainAxisAlignment: MainAxisAlignment.spaceBetween,
          // crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Spacer(),
            Text(
              texts[0],
              style: TextStyle(color: Colors.white, fontSize: 20),
            ),
            Spacer(),
            // Takes up the remaining space between the first and second text
            Text(
              texts[1],
              style: TextStyle(color: Colors.white, fontSize: 20),
            ),
            Spacer(),
            Text(
              texts[2],
              style: TextStyle(color: Colors.white, fontSize: 20),
            ),
            Spacer(),
          ],
        ),
      ),
    );
  }

  Future<void> playSound(path) async{
    await player.play(AssetSource(path));

  }
}
