import 'package:flutter/material.dart';
import '../utils/constants.dart';
import '../widgets/gradient_header.dart';
import 'quiz_screen.dart';

/// Setup screen where user enters name and selects difficulty
class SetupScreen extends StatefulWidget {
  const SetupScreen({super.key});

  @override
  State<SetupScreen> createState() => _SetupScreenState();
}

class _SetupScreenState extends State<SetupScreen> {
  final TextEditingController _nameController = TextEditingController();
  String? _selectedDifficulty;
  final List<String> _difficulties = ['Easy', 'Medium', 'Hard'];

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppConstants.paddingLarge),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: AppConstants.paddingLarge),
            const GradientHeader(
              title: 'Player Setup',
              icon: Icons.account_circle,
            ),
            const SizedBox(height: AppConstants.paddingXLarge),
            _buildNameField(),
            const SizedBox(height: AppConstants.paddingLarge),
            _buildDifficultyDropdown(),
            const SizedBox(height: AppConstants.paddingXLarge),
            _buildStartButton(),
          ],
        ),
      ),
    );
  }

  AppBar _buildAppBar() {
    return AppBar(
      title: const Text('Quiz Setup'),
      backgroundColor: Theme.of(context).colorScheme.inversePrimary,
    );
  }

  Widget _buildNameField() {
    return TextField(
      controller: _nameController,
      decoration: const InputDecoration(
        labelText: 'Enter your name',
        hintText: 'John Doe',
        border: OutlineInputBorder(),
        prefixIcon: Icon(Icons.person),
      ),
    );
  }

  Widget _buildDifficultyDropdown() {
    return DropdownButtonFormField<String>(
      decoration: const InputDecoration(
        labelText: 'Select Difficulty',
        border: OutlineInputBorder(),
        prefixIcon: Icon(Icons.speed),
      ),
      value: _selectedDifficulty,
      items: _difficulties.map(_buildDifficultyItem).toList(),
      onChanged: (value) {
        setState(() => _selectedDifficulty = value);
      },
    );
  }

  DropdownMenuItem<String> _buildDifficultyItem(String difficulty) {
    return DropdownMenuItem<String>(
      value: difficulty,
      child: Row(
        children: [
          Icon(
            _getDifficultyIcon(difficulty),
            color: _getDifficultyColor(difficulty),
          ),
          const SizedBox(width: 10),
          Text(difficulty),
        ],
      ),
    );
  }

  IconData _getDifficultyIcon(String difficulty) {
    switch (difficulty) {
      case 'Easy':
        return Icons.sentiment_satisfied;
      case 'Medium':
        return Icons.sentiment_neutral;
      default:
        return Icons.sentiment_very_dissatisfied;
    }
  }

  Color _getDifficultyColor(String difficulty) {
    switch (difficulty) {
      case 'Easy':
        return AppConstants.successColor;
      case 'Medium':
        return AppConstants.warningColor;
      default:
        return AppConstants.errorColor;
    }
  }

  Widget _buildStartButton() {
    return ElevatedButton(
      onPressed: _startQuiz,
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.all(AppConstants.paddingMedium),
        backgroundColor: AppConstants.primaryColor,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppConstants.borderRadiusMedium),
        ),
      ),
      child: const Text(
        'Start Quiz',
        style: TextStyle(
          fontSize: AppConstants.fontSizeMedium,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  void _startQuiz() {
    if (_isFormValid()) {
      _navigateToQuiz();
    } else {
      _showValidationError();
    }
  }

  bool _isFormValid() {
    return _nameController.text.isNotEmpty && _selectedDifficulty != null;
  }

  void _navigateToQuiz() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => QuizScreen(
          playerName: _nameController.text,
          difficulty: _selectedDifficulty!,
        ),
      ),
    );
  }

  void _showValidationError() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Please enter your name and select a difficulty'),
      ),
    );
  }
}
