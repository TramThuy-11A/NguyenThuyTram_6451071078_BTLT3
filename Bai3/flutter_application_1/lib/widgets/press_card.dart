import 'package:flutter/material.dart';
import '../utils/constants.dart';

class PressCard extends StatelessWidget {
  const PressCard({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onLongPress: () {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(AppConstants.message),
          ),
        );
      },
      child: const Card(
        elevation: 4,
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Text(
            'Press and hold me',
            style: TextStyle(fontSize: 18),
          ),
        ),
      ),
    );
  }
}