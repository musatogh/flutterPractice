import 'package:flutter/material.dart';
import 'topics/const_and_final.dart';
import 'topics/stateless_and_stateful_setState.dart';
import 'topics/inherited_widget.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Practice',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.blueGrey),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  void _openTopic(BuildContext context, String title, Widget page) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder:
            (_) => Scaffold(
              appBar: AppBar(title: Text(title)),
              body: Padding(padding: const EdgeInsets.all(16.0), child: page),
            ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> topics = [
      {'number': '1', 'title': 'Const and Final', 'page': ConstAndFinalDemo()},
      {
        'number': '2',
        'title': 'Stateless and Stateful Widget and setState',
        'page': const StatelessAndStatefulDemo(),
      },
      {
        'number': '3',
        'title': 'InheritedWidget',
        'page': const InheritedWidgetDemo(),
      },
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Flutter Practice')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Welcome',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Table(
              border: TableBorder.all(color: Colors.grey.shade400),
              columnWidths: const {
                0: FixedColumnWidth(50),
                1: FlexColumnWidth(),
              },
              children: [
                // Table Header
                TableRow(
                  decoration: BoxDecoration(color: Colors.grey.shade200),
                  children: const [
                    Padding(
                      padding: EdgeInsets.all(12.0),
                      child: Text(
                        '#',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.all(12.0),
                      child: Text(
                        'Topic',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
                // Clickable Topic Rows
                ...topics.map((topic) {
                  return TableRow(
                    children: [
                      TableRowInkWell(
                        onTap:
                            () => _openTopic(
                              context,
                              topic['title'],
                              topic['page'],
                            ),
                        child: Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Text(topic['number']),
                        ),
                      ),
                      TableRowInkWell(
                        onTap:
                            () => _openTopic(
                              context,
                              topic['title'],
                              topic['page'],
                            ),
                        child: Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Text(topic['title']),
                        ),
                      ),
                    ],
                  );
                }),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
