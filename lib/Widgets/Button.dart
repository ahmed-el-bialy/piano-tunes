import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';

import '../helper/player.dart';

class KeyButton extends StatelessWidget {
  final MaterialColor kColor;
  final String spath;

  KeyButton({super.key, required this.kColor, required this.spath});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: GestureDetector(
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  kColor[700]!,
                  kColor[500]!,
                  kColor[300]!,
                  kColor[200]!,
                ],
              ),
              color: kColor,
              borderRadius: BorderRadiusGeometry.circular(15),
              boxShadow: [
                BoxShadow(
                  color: kColor.withValues(alpha: .8),
                  blurRadius: 15,
                  spreadRadius: 1,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Center(
              child: Icon(
                Icons.music_note_outlined,
                color: Colors.white.withValues(alpha: .7),
                size: 28,
              ),
            ),
          ),
          onTap: () async {
            await player.stop();
            await player.play(AssetSource(spath));
          },
        ),
      ),
    );
  }
}
