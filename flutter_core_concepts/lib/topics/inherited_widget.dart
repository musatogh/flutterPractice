import 'package:flutter/material.dart';
import 'inherited_widget_2.dart';

// 1. THE INHERITED WIDGET (Broadcasts data down the widget tree)
class UserProvider extends InheritedWidget {
  final String userName;

  const UserProvider({super.key, required this.userName, required super.child});

  static UserProvider of(BuildContext context) {
    final UserProvider? result =
        context.dependOnInheritedWidgetOfExactType<UserProvider>();
    assert(result != null, 'No UserProvider found in context');
    return result!;
  }

  @override
  bool updateShouldNotify(UserProvider oldWidget) {
    return userName != oldWidget.userName;
  }
}

// 2. MAIN SCREEN FOR THIS TOPIC
class InheritedWidgetDemo extends StatelessWidget {
  const InheritedWidgetDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return const UserProvider(
      userName: 'Toghrul',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'InheritedWidget Demo',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 12),
          MiddleBox(),
        ],
      ),
    );
  }
}

// 3. MIDDLE WIDGET (Knows nothing about userName)
class MiddleBox extends StatelessWidget {
  const MiddleBox({super.key});

  @override
  Widget build(BuildContext context) {
    return const Card(
      child: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Middle Widget (no data passed through me)'),
            SizedBox(height: 8),
            DeepChildWidget(),
          ],
        ),
      ),
    );
  }
}

// 4. DEEP CHILD WIDGET (Reads userName & sends it to Screen 2)
class DeepChildWidget extends StatelessWidget {
  const DeepChildWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final String name = UserProvider.of(context).userName;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Deep Child says: Hello, $name!',
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.blue,
          ),
        ),
        const SizedBox(height: 12),
        ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => InheritedWidgetSecondScreen(userName: name),
              ),
            );
          },
          child: const Text('Go to 2nd Screen'),
        ),
      ],
    );
  }
}
