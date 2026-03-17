import 'package:flutter/material.dart';

class PointerBox extends StatefulWidget {
  const PointerBox({super.key});

  @override
  State<PointerBox> createState() => _PointerBoxState();
}

class _PointerBoxState extends State<PointerBox> {

  double x = 0;
  double y = 0;

  void updatePosition(PointerDownEvent event) {
    setState(() {
      x = event.localPosition.dx;
      y = event.localPosition.dy;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Listener(
      onPointerDown: updatePosition,
      child: Container(
        width: double.infinity,
        height: double.infinity,
        color: Colors.blue[100],
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Touch anywhere",
              style: TextStyle(fontSize: 20),
            ),
            const SizedBox(height: 20),
            Text(
              "X: ${x.toStringAsFixed(2)}",
              style: const TextStyle(fontSize: 18),
            ),
            Text(
              "Y: ${y.toStringAsFixed(2)}",
              style: const TextStyle(fontSize: 18),
            ),
          ],
        ),
      ),
    );
  }
}