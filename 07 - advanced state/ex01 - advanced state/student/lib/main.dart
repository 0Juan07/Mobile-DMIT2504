import 'package:flutter/material.dart';

import 'package:provider/provider.dart';
import 'models/user.dart';

import 'pages/home_page.dart';

void main() {
  // from ChangeNotifierProvider to provide access to our statefuk user instances in any wedget
  runApp(
    ChangeNotifierProvider(
      create: (context) => User('Jane', 'Doe'),
      child: const MainApp(),
    ),
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(body: Center(child: HomePage())),
    );
  }
}
