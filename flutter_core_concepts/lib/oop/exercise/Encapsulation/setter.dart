class Thermostat {
  double _celsius = 22.0;

  double get celsius => _celsius;

  set celsius(double value) {
    if (value < 10.0 || value > 35.0) {
      throw ArgumentError('Temperature must be between 10°C and 35°C');
    }
    _celsius = value;
  }

  // Bonus: Virtual property (no backing variable needed)
  double get fahrenheit => (_celsius * 9 / 5) + 32;
  set fahrenheit(double value) =>
      celsius = (value - 32) * 5 / 9; // Reuses the celsius guardrail!
}

void main() {
  final t = Thermostat();
  t.celsius = 25.5;
  print(
    '${t.celsius}°C / ${t.fahrenheit.toStringAsFixed(1)}°F',
  ); // 25.5°C / 77.9°F

  // Test the guardrail
  try {
    t.celsius = 50.0; // Triggers ArgumentError
  } on ArgumentError catch (e) {
    print('Caught expected error: ${e.message}');
  }
}
