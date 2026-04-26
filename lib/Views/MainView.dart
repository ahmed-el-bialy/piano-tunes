import 'package:flutter/material.dart';
import 'package:piano_tunes/Models/KeyModel.dart';
import 'package:piano_tunes/Widgets/Button.dart';

class MainView extends StatelessWidget {
  MainView({super.key});

  List<KeyModel> Keys = [
    KeyModel(keyColor: Colors.deepPurple, soundPath: "note1.wav"),
    KeyModel(keyColor: Colors.indigo, soundPath: "note2.wav"),
    KeyModel(keyColor: Colors.blue, soundPath: "note3.wav"),
    KeyModel(keyColor: Colors.teal, soundPath: "note4.wav"),
    KeyModel(keyColor: Colors.green, soundPath: "note5.wav"),
    KeyModel(keyColor: Colors.amber, soundPath: "note6.wav"),
    KeyModel(keyColor: Colors.deepOrange, soundPath: "note7.wav"),
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Color(0xff121212),
        appBar: AppBar(
          title: Text("Piano Tunes", style: TextStyle(color: Colors.white70)),
          centerTitle: true,
          backgroundColor: Colors.transparent,
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0,vertical: 10),
          child: Column(
            children: List.generate(Keys.length, (int index) {
              return KeyButton(
                kColor: Keys[index].keyColor,
                spath: Keys[index].soundPath,
              );
            }),
          ),
        ),
      ),
    );
  }
}
