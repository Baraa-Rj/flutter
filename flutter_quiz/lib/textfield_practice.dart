import 'package:flutter/material.dart';

void main() {
  runApp(const TextFieldPracticeApp());
}

class TextFieldPracticeApp extends StatelessWidget {
  const TextFieldPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TextField Practice',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const TextFieldScreen(),
    );
  }
}

class TextFieldScreen extends StatefulWidget {
  const TextFieldScreen({super.key});

  @override
  State<TextFieldScreen> createState() => _TextFieldScreenState();
}

class _TextFieldScreenState extends State<TextFieldScreen> {
  // IMPORTANT: TextEditingController reads text from TextField
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _ageController = TextEditingController();

  String _displayMessage = '';

  // Method to show welcome message
  void _showWelcomeMessage() {
    // Check if name is not empty
    if (_nameController.text.isNotEmpty && _ageController.text.isNotEmpty) {
      setState(() {
        _displayMessage = 'Welcome ${_nameController.text}!\nYou are ${_ageController.text} years old.';
      });
    } else {
      setState(() {
        _displayMessage = 'Please fill in all fields!';
      });
    }
  }

  // Method to clear all fields
  void _clearFields() {
    _nameController.clear();
    _ageController.clear();
    setState(() {
      _displayMessage = '';
    });
  }

  // IMPORTANT: Always dispose controllers to prevent memory leaks
  @override
  void dispose() {
    _nameController.dispose();
    _ageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('TextField Practice'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'User Information',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),

            // TextField 1: Name input
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Enter your name',
                hintText: 'John Doe',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person),
              ),
            ),
            const SizedBox(height: 20),

            // TextField 2: Age input (numbers only)
            TextField(
              controller: _ageController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Enter your age',
                hintText: '25',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.cake),
              ),
            ),
            const SizedBox(height: 30),

            // Submit button
            ElevatedButton(
              onPressed: _showWelcomeMessage,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.all(16),
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
              ),
              child: const Text(
                'Submit',
                style: TextStyle(fontSize: 18),
              ),
            ),
            const SizedBox(height: 10),

            // Clear button
            OutlinedButton(
              onPressed: _clearFields,
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.all(16),
              ),
              child: const Text(
                'Clear',
                style: TextStyle(fontSize: 18),
              ),
            ),
            const SizedBox(height: 30),

            // Display message
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blue.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.blue),
              ),
              child: Text(
                _displayMessage.isEmpty ? 'Your message will appear here' : _displayMessage,
                style: TextStyle(
                  fontSize: 18,
                  color: _displayMessage.isEmpty ? Colors.grey : Colors.blue[900],
                  fontWeight: FontWeight.w500,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
