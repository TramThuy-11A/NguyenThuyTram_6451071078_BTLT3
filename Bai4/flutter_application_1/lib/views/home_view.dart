import 'package:flutter/material.dart';
import '../widgets/tap_counter.dart';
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
        child: TapCounter(),
      ),
    );
  }
}