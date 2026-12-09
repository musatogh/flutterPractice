import 'package:flutter/material.dart';
import 'counter_controller.dart';

void main() => runApp(const MaterialApp(home: CounterScreen()));

class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key});

  @override
  State<CounterScreen> createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {
  final _controller = CounterController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ChangeNotifier Demo')),
      body: Center(
        child: ListenableBuilder(
          listenable: _controller,
          builder: (context, child) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (_controller.isLoading)
                  const CircularProgressIndicator()
                else
                  Text(
                    'Count: ${_controller.count}',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed:
                      _controller.isLoading ? null : _controller.incrementAsync,
                  child: const Text('Increment Async'),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
