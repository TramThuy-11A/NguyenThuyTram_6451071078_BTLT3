import 'package:flutter/material.dart';
import '../widgets/press_card.dart';
import '../utils/constants.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppConstants.appTitle),
      ),
      body: const Center(
        child: PressCard(),
      ),
    );
  }
}