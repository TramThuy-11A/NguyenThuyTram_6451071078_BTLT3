import 'package:flutter/material.dart';

class DraggableCircle extends StatefulWidget {
  const DraggableCircle({super.key});

  @override
  State<DraggableCircle> createState() => _DraggableCircleState();
}

class _DraggableCircleState extends State<DraggableCircle> {

  double top = 200;
  double left = 150;

  void updatePosition(DragUpdateDetails details) {
    setState(() {
      top += details.delta.dy;
      left += details.delta.dx;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [

        Positioned(
          top: top,
          left: left,
          child: GestureDetector(
            onPanUpdate: updatePosition,
            child: Container(
              width: 80,
              height: 80,
              decoration: const BoxDecoration(
                color: Colors.blue,
                shape: BoxShape.circle,
              ),
            ),
          ),
        ),

      ],
    );
  }
}