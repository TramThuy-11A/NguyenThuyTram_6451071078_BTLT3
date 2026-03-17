import 'package:flutter/material.dart';

class ColorBox extends StatefulWidget {
  const ColorBox({super.key});

  @override
  State<ColorBox> createState() => _ColorBoxState();
}

class _ColorBoxState extends State<ColorBox> {

  Color boxColor = Colors.blue;

  void changeColor() {
    setState(() {
      if (boxColor == Colors.blue) {
        boxColor = Colors.red;
      } else {
        boxColor = Colors.blue;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onDoubleTap: changeColor,
      child: Container(
        width: 150,
        height: 150,
        color: boxColor,
      ),
    );
  }
}