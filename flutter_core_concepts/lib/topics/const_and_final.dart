import 'dart:math';
import 'package:flutter/material.dart';

class ConstAndFinalDemo extends StatelessWidget {
  // 'const': Already known before runtime, cannot change during app execution
  static const String headerText = "Let's find your lucky number";

  // 'final': Set once at runtime, cannot change afterwards
  final int luckyNumber = Random().nextInt(10) + 1;

  ConstAndFinalDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              headerText,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              'Your lucky number for this run is: $luckyNumber',
              style: const TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
