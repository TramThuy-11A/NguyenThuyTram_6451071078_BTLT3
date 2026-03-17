import 'package:flutter/material.dart';
import '../utils/constants.dart';

class TapCounter extends StatefulWidget {
  const TapCounter({super.key});

  @override
  State<TapCounter> createState() => _TapCounterState();
}

class _TapCounterState extends State<TapCounter> {

  int count = 0;

  void increaseCount() {
    setState(() {
      count++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [

        Text(
          "Tap count: $count",
          style: const TextStyle(fontSize: 22),
        ),

        const SizedBox(height: 20),

        ElevatedButton(
          onPressed: increaseCount,
          child: const Text(AppConstants.buttonText),
        )

      ],
    );
  }
}