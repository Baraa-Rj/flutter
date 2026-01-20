import 'dart:async';
import 'package:flutter/material.dart';
import '../utils/constants.dart';
import '../utils/quiz_data.dart';
import '../widgets/styled_answer_button.dart';
import 'results_screen.dart';

/// Quiz screen where user answers questions
class QuizScreen extends StatefulWidget {
  final String playerName;
  final String difficulty;

  const QuizScreen({
    super.key,
    required this.playerName,
    required this.difficulty,
  });

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _currentQuestionIndex = 0;
  int _score = 0;
  int _timeElapsed = 0;
  Timer? _timer;

  final List<Map<String, Object>> _questions = QuizData.questions;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        _timeElapsed++;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: Padding(
        padding: const EdgeInsets.all(AppConstants.paddingMedium),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildQuestionCounter(),
            const SizedBox(height: 10),
            _buildQuestionText(),
            const SizedBox(height: AppConstants.paddingLarge),
            ..._buildAnswerButtons(),
          ],
        ),
      ),
    );
  }

  AppBar _buildAppBar() {
    return AppBar(
      title: Text(
        '${widget.playerName} - ${widget.difficulty} - Time: $_timeElapsed s',
      ),
      leading: IconButton(
        icon: const Icon(Icons.arrow_back),
        onPressed: () => Navigator.pop(context),
      ),
    );
  }

  Widget _buildQuestionCounter() {
    return Text(
      'Question ${_currentQuestionIndex + 1}/${_questions.length}',
      style: const TextStyle(
        fontSize: AppConstants.fontSizeMedium,
        color: Colors.grey,
      ),
      textAlign: TextAlign.center,
    );
  }

  Widget _buildQuestionText() {
    return Text(
      _questions[_currentQuestionIndex]['question'] as String,
      style: const TextStyle(
        fontSize: AppConstants.fontSizeLarge,
        fontWeight: FontWeight.bold,
      ),
      textAlign: TextAlign.center,
    );
  }

  List<Widget> _buildAnswerButtons() {
    final options = _questions[_currentQuestionIndex]['options'] as List<String>;
    return options.map((option) {
      return StyledAnswerButton(
        text: option,
        onPressed: () => _answerQuestion(option),
      );
    }).toList();
  }

  void _answerQuestion(String selectedAnswer) {
    final correctAnswer = _questions[_currentQuestionIndex]['answer'] as String;

    if (selectedAnswer == correctAnswer) {
      _score++;
    }

    setState(() {
      _currentQuestionIndex++;
    });

    if (_isQuizComplete()) {
      _navigateToResults();
    }
  }

  bool _isQuizComplete() {
    return _currentQuestionIndex >= _questions.length;
  }

  void _navigateToResults() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => ResultsScreen(
          score: _score,
          totalQuestions: _questions.length,
          timeElapsed: _timeElapsed,
          playerName: widget.playerName,
        ),
      ),
    );
  }
}
