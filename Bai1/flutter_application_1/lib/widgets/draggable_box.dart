import 'package:flutter/material.dart';

class DraggableBox extends StatelessWidget {
  const DraggableBox({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('You tapped the box!'),
          ),
        );
      },
      child: Container(
        width: 150,
        height: 150,
        color: Colors.blue,
        alignment: Alignment.center,
        child: const Text(
          'Tap here',
          style: TextStyle(color: Colors.white, fontSize: 18),
        ),
      ),
    );
  }
}