import 'package:flutter/material.dart';
import 'package:spend_summary/screens/spend_summary_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Spend Summary',
      debugShowCheckedModeBanner: false,
      home: SpendSummaryScreen() ,
    );
  }
}

