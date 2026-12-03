import 'package:flutter/material.dart';

// 1. THE INHERITED WIDGET (Broadcasts data down the widget tree)
class UserProvider extends InheritedWidget {
  final String userName;

  const UserProvider({super.key, required this.userName, required super.child});

  // Helper method so any child below can easily read the data
  static UserProvider of(BuildContext context) {
    final UserProvider? result =
        context.dependOnInheritedWidgetOfExactType<UserProvider>();
    assert(result != null, 'No UserProvider found in context');
    return result!;
  }

  // Tells Flutter to rebuild listening children ONLY if userName changed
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
    // Wrap the tree with UserProvider at the top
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
          // MiddleBox takes NO parameters!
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
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text('Middle Widget (no data passed through me)'),
            SizedBox(height: 8),
            DeepChildWidget(),
          ],
        ),
      ),
    );
  }
}

// 4. DEEP CHILD WIDGET (Reads userName directly from context)
class DeepChildWidget extends StatelessWidget {
  const DeepChildWidget({super.key});

  @override
  Widget build(BuildContext context) {
    // Directly accesses UserProvider above it in the tree
    final String name = UserProvider.of(context).userName;

    return Text(
      'Deep Child says: Hello, $name!',
      style: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.bold,
        color: Colors.blue,
      ),
    );
  }
}
