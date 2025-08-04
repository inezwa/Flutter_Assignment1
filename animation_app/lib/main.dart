import 'package:flutter/material.dart';
import 'screens/features_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Task 3 Demo',
      theme: ThemeData.dark(),
      debugShowCheckedModeBanner: false,
      home: FeaturesScreen(),
    );
  }
}
