import 'package:flutter/material.dart';

void main() {
  runApp(const DropdownPracticeApp());
}

class DropdownPracticeApp extends StatelessWidget {
  const DropdownPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dropdown Practice',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        useMaterial3: true,
      ),
      home: const DropdownScreen(),
    );
  }
}

class DropdownScreen extends StatefulWidget {
  const DropdownScreen({super.key});

  @override
  State<DropdownScreen> createState() => _DropdownScreenState();
}

class _DropdownScreenState extends State<DropdownScreen> {
  // IMPORTANT: String? means it can be null (no selection yet)
  String? _selectedFruit;
  String? _selectedColor;

  String _displayMessage = '';

  // Lists of options
  final List<String> _fruits = ['Apple', 'Orange', 'Mango', 'Banana', 'Grapes'];
  final List<String> _colors = ['Red', 'Blue', 'Green', 'Yellow', 'Purple'];

  void _showSelection() {
    if (_selectedFruit != null && _selectedColor != null) {
      setState(() {
        _displayMessage = 'You selected:\n$_selectedFruit in $_selectedColor color';
      });
    } else {
      setState(() {
        _displayMessage = 'Please select both options!';
      });
    }
  }

  void _resetSelection() {
    setState(() {
      _selectedFruit = null;
      _selectedColor = null;
      _displayMessage = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Dropdown Practice'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Make Your Selection',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 40),

            // Label for first dropdown
            const Text(
              'Select a Fruit:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 10),

            // DROPDOWN 1: Fruits
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.green, width: 2),
                borderRadius: BorderRadius.circular(8),
              ),
              child: DropdownButton<String>(
                hint: const Text('Choose a fruit'),
                value: _selectedFruit,
                isExpanded: true,
                underline: const SizedBox(), // Remove default underline
                icon: const Icon(Icons.arrow_drop_down, color: Colors.green),
                // items: Convert list to DropdownMenuItem list
                items: _fruits.map((String fruit) {
                  return DropdownMenuItem<String>(
                    value: fruit,
                    child: Row(
                      children: [
                        const Icon(Icons.apple, color: Colors.green),
                        const SizedBox(width: 10),
                        Text(fruit),
                      ],
                    ),
                  );
                }).toList(),
                // onChanged: Called when user selects an item
                onChanged: (String? newValue) {
                  setState(() {
                    _selectedFruit = newValue;
                  });
                },
              ),
            ),
            const SizedBox(height: 30),

            // Label for second dropdown
            const Text(
              'Select a Color:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 10),

            // DROPDOWN 2: Colors
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.green, width: 2),
                borderRadius: BorderRadius.circular(8),
              ),
              child: DropdownButton<String>(
                hint: const Text('Choose a color'),
                value: _selectedColor,
                isExpanded: true,
                underline: const SizedBox(),
                icon: const Icon(Icons.arrow_drop_down, color: Colors.green),
                items: _colors.map((String color) {
                  return DropdownMenuItem<String>(
                    value: color,
                    child: Row(
                      children: [
                        Icon(Icons.palette, color: _getColor(color)),
                        const SizedBox(width: 10),
                        Text(color),
                      ],
                    ),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  setState(() {
                    _selectedColor = newValue;
                  });
                },
              ),
            ),
            const SizedBox(height: 40),

            // Show Selection button
            ElevatedButton(
              onPressed: _showSelection,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.all(16),
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
              ),
              child: const Text(
                'Show Selection',
                style: TextStyle(fontSize: 18),
              ),
            ),
            const SizedBox(height: 10),

            // Reset button
            OutlinedButton(
              onPressed: _resetSelection,
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.all(16),
              ),
              child: const Text(
                'Reset',
                style: TextStyle(fontSize: 18),
              ),
            ),
            const SizedBox(height: 30),

            // Display message
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.green.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.green),
              ),
              child: Text(
                _displayMessage.isEmpty ? 'Your selection will appear here' : _displayMessage,
                style: TextStyle(
                  fontSize: 18,
                  color: _displayMessage.isEmpty ? Colors.grey : Colors.green[900],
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

  // Helper method to get color from string
  Color _getColor(String colorName) {
    switch (colorName) {
      case 'Red':
        return Colors.red;
      case 'Blue':
        return Colors.blue;
      case 'Green':
        return Colors.green;
      case 'Yellow':
        return Colors.yellow;
      case 'Purple':
        return Colors.purple;
      default:
        return Colors.grey;
    }
  }
}
