import 'package:flutter/material.dart';
import 'inherited_widget.dart';

class InheritedWidgetSecondScreen extends StatelessWidget {
  final String userName;

  const InheritedWidgetSecondScreen({super.key, required this.userName});

  @override
  Widget build(BuildContext context) {
    // Wrap the 2nd screen in UserProvider so child widgets on this screen
    // can also read userName via UserProvider.of(context)
    return UserProvider(
      userName: userName,
      child: Scaffold(
        appBar: AppBar(title: const Text('InheritedWidget - Screen 2')),
        body: const Padding(
          padding: EdgeInsets.all(16.0),
          child: SecondScreenContent(),
        ),
      ),
    );
  }
}

// Child widget on the 2nd screen reading userName via InheritedWidget
class SecondScreenContent extends StatelessWidget {
  const SecondScreenContent({super.key});

  @override
  Widget build(BuildContext context) {
    final String nameFromInherited = UserProvider.of(context).userName;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Welcome to Screen 2!',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              'Received username via InheritedWidget: $nameFromInherited',
              style: const TextStyle(fontSize: 16, color: Colors.green),
            ),
          ],
        ),
      ),
    );
  }
}
