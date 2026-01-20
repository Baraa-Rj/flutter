import 'package:flutter/material.dart';
import 'screens/welcome_screen.dart';

/// Main entry point of the Flutter Quiz App
void main() {
  runApp(const QuizApp());
}

/// Root widget of the application
class QuizApp extends StatelessWidget {
  const QuizApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Quiz App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const WelcomeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
