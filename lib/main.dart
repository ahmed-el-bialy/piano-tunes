import 'package:flutter/material.dart';
import 'Views/MainView.dart';

void main(){
  runApp(PianoTunes());
}



class PianoTunes extends StatelessWidget {
  const PianoTunes({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MainView(),
    );
  }
}
