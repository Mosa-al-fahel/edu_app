import 'package:flutter/material.dart';

class TextsBubbles extends StatelessWidget {
  final String text;
  final bool amISender;
  const TextsBubbles({super.key, required this.text, required this.amISender});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: amISender
          ? AlignmentGeometry.topLeft
          : AlignmentGeometry.topLeft,
      child: Container(
        padding: EdgeInsets.all(6),
        margin: EdgeInsets.symmetric(vertical: 4),
        constraints: BoxConstraints(maxWidth: 270),
        decoration: BoxDecoration(
          color: Colors.blueGrey,
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
        child: Text(text),
      ),
    );
  }
}
