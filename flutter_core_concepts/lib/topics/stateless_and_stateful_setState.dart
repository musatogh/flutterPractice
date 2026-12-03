import 'package:flutter/material.dart';

// Main container screen combining both widgets
class StatelessAndStatefulDemo extends StatelessWidget {
  const StatelessAndStatefulDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 1. StatelessWidget: Static instruction text
        InstructionText(),
        SizedBox(height: 16),
        // 2. StatefulWidget: Button that remembers and toggles its color
        ColorToggleButton(),
      ],
    );
  }
}

// STATELESS: Only displays text, has no internal memory
class InstructionText extends StatelessWidget {
  const InstructionText({super.key});

  @override
  Widget build(BuildContext context) {
    return const Text(
      "Click button to change button's color",
      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
    );
  }
}

// STATEFUL: Holds 'isGreen' in memory and updates UI when tapped
class ColorToggleButton extends StatefulWidget {
  const ColorToggleButton({super.key});

  @override
  State<ColorToggleButton> createState() => _ColorToggleButtonState();
}

class _ColorToggleButtonState extends State<ColorToggleButton> {
  bool isGreen = true;

  void _toggleColor() {
    setState(() {
      isGreen = !isGreen; // Flips true -> false -> true
    });
  }

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: _toggleColor,
      style: ElevatedButton.styleFrom(
        backgroundColor: isGreen ? Colors.green : Colors.red,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
      ),
      child: Text(
        isGreen ? 'Green (Tap to turn Red)' : 'Red (Tap to turn Green)',
        style: const TextStyle(fontSize: 16),
      ),
    );
  }
}
