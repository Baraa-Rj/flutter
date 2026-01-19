import 'dart:async';

import 'package:flutter/material.dart';

void main() {
  runApp(const QuizApp());
}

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
    );
  }
}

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

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.quiz, size: 120, color: Colors.white),
              const SizedBox(height: 30),
              const Text(
                'Flutter Quiz App',
                style: TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Test your knowledge!',
                style: TextStyle(fontSize: 18, color: Colors.white70),
              ),
              const SizedBox(height: 50),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const SetupScreen(),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.deepPurple,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 15,
                  ),
                  textStyle: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                child: const Text('Start Quiz'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ResultsScreen extends StatelessWidget {
  final int score;
  final int totalQuestions;
  final int timeElapsed;
  final String playerName;

  const ResultsScreen({
    super.key,
    required this.score,
    required this.totalQuestions,
    required this.timeElapsed,
    required this.playerName,
  });

  @override
  Widget build(BuildContext context) {
    final percentage = (score / totalQuestions * 100).toStringAsFixed(1);

    return Scaffold(
      appBar: AppBar(title: const Text('Quiz Results')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.emoji_events, size: 120, color: Colors.amber),
              const SizedBox(height: 30),
              Text(
                'Congratulations, $playerName!',
                style: const TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              Text(
                '$score / $totalQuestions',
                style: const TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple,
                ),
              ),
              Text(
                '$percentage% Correct',
                style: TextStyle(fontSize: 20, color: Colors.grey[600]),
              ),
              const SizedBox(height: 10),
              Text(
                'Time: ${timeElapsed}s',
                style: TextStyle(fontSize: 18, color: Colors.grey[600]),
              ),
              const SizedBox(height: 40),
              ElevatedButton.icon(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: const Icon(Icons.home),
                label: const Text('Back to Home'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 30,
                    vertical: 15,
                  ),
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                  textStyle: const TextStyle(fontSize: 18),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SetupScreen extends StatefulWidget {
  const SetupScreen({super.key});

  @override
  State<SetupScreen> createState() => _SetupScreenState();
}

class _SetupScreenState extends State<SetupScreen> {
  final TextEditingController _nameController = TextEditingController();
  String? _selectedDifficulty;
  final List<String> _difficulties = ['Easy', 'Medium', 'Hard'];
  void startQuiz() {
    if (_nameController.text.isNotEmpty && _selectedDifficulty != null) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => QuizScreen(
            playerName: _nameController.text,
            difficulty: _selectedDifficulty!,
          ),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter your name and select a difficulty'),
        ),
      );
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Quiz Setup'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 20),
            // Header with BoxDecoration
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Colors.deepPurple, Colors.purpleAccent],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.deepPurple.withValues(alpha: 0.3),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: const Column(
                children: [
                  Icon(Icons.account_circle, size: 60, color: Colors.white),
                  SizedBox(height: 10),
                  Text(
                    'Player Setup',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
            // Name TextField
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
            // Difficulty Dropdown
            DropdownButtonFormField<String>(
              decoration: const InputDecoration(
                labelText: 'Select Difficulty',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.speed),
              ),
              value: _selectedDifficulty,
              items: _difficulties.map((difficulty) {
                return DropdownMenuItem<String>(
                  value: difficulty,
                  child: Row(
                    children: [
                      Icon(
                        difficulty == 'Easy'
                            ? Icons.sentiment_satisfied
                            : difficulty == 'Medium'
                                ? Icons.sentiment_neutral
                                : Icons.sentiment_very_dissatisfied,
                        color: difficulty == 'Easy'
                            ? Colors.green
                            : difficulty == 'Medium'
                                ? Colors.orange
                                : Colors.red,
                      ),
                      const SizedBox(width: 10),
                      Text(difficulty),
                    ],
                  ),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  _selectedDifficulty = value;
                });
              },
            ),
            const SizedBox(height: 30),
            // Start Button with BoxDecoration style
            ElevatedButton(
              onPressed: startQuiz,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.all(16),
                backgroundColor: Colors.deepPurple,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'Start Quiz',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _QuizScreenState extends State<QuizScreen> {
  int currentQuestionIndex = 0;
  int score = 0;
  int _timeElapsed = 0;
  Timer? _timer;

  final List<Map<String, Object>> questions = [
    {
      'question': 'Which widget type can change its state and rebuild the UI?',
      'options': ['StatelessWidget', 'StatefulWidget', 'Container', 'Text'],
      'answer': 'StatefulWidget',
    },
    {
      'question': 'What class is used to read text from a TextField?',
      'options': ['TextReader', 'TextController', 'TextEditingController', 'InputController'],
      'answer': 'TextEditingController',
    },
    {
      'question': 'What method must you call to update the UI in a StatefulWidget?',
      'options': ['update()', 'rebuild()', 'setState()', 'refresh()'],
      'answer': 'setState()',
    },
    {
      'question': 'What should you ALWAYS do with a TextEditingController when done?',
      'options': ['Clear it', 'Reset it', 'Dispose it', 'Delete it'],
      'answer': 'Dispose it',
    },
    {
      'question': 'What type should a DropdownButton value be initially?',
      'options': ['String', 'String?', 'Object', 'dynamic'],
      'answer': 'String?',
    },
    {
      'question': 'Which Navigator method allows you to go back to the previous screen?',
      'options': ['Navigator.push()', 'Navigator.pop()', 'Navigator.back()', 'Navigator.return()'],
      'answer': 'Navigator.pop()',
    },
    {
      'question': 'Which BoxDecoration property creates rounded corners?',
      'options': ['corners', 'borderRadius', 'rounded', 'edgeRadius'],
      'answer': 'borderRadius',
    },
    {
      'question': 'Which lifecycle method runs ONCE when a widget is created?',
      'options': ['build()', 'initState()', 'dispose()', 'createState()'],
      'answer': 'initState()',
    },
    {
      'question': 'Which lifecycle method runs ONCE when a widget is destroyed?',
      'options': ['build()', 'initState()', 'dispose()', 'destroyState()'],
      'answer': 'dispose()',
    },
    {
      'question': 'What property adds an icon to the left of a TextField?',
      'options': ['icon', 'leftIcon', 'prefixIcon', 'startIcon'],
      'answer': 'prefixIcon',
    },
    {
      'question': 'Which widget makes a column scrollable?',
      'options': ['ScrollView', 'ScrollableColumn', 'SingleChildScrollView', 'ListView'],
      'answer': 'SingleChildScrollView',
    },
    {
      'question': 'What does Navigator.pushReplacement() do?',
      'options': [
        'Pushes a new screen',
        'Replaces current screen (no back button)',
        'Refreshes current screen',
        'Replaces app theme',
      ],
      'answer': 'Replaces current screen (no back button)',
    },
    {
      'question': 'Which property of BoxDecoration creates a shadow?',
      'options': ['shadow', 'dropShadow', 'boxShadow', 'elevation'],
      'answer': 'boxShadow',
    },
    {
      'question': 'What operator expands a list into individual items?',
      'options': ['*', '...', '++', '<<'],
      'answer': '...',
    },
    {
      'question': 'How do you access widget properties in a State class?',
      'options': ['this.property', 'widget.property', 'super.property', 'parent.property'],
      'answer': 'widget.property',
    },
    {
      'question': 'What does the hintText property do in InputDecoration?',
      'options': [
        'Shows error message',
        'Shows placeholder text',
        'Shows validation text',
        'Shows tooltip',
      ],
      'answer': 'Shows placeholder text',
    },
    {
      'question': 'Which class creates a repeating timer?',
      'options': ['Timer.repeat()', 'Timer.periodic()', 'Timer.interval()', 'RepeatingTimer()'],
      'answer': 'Timer.periodic()',
    },
    {
      'question': 'What must you do to prevent memory leaks with Timers?',
      'options': ['Stop it', 'Cancel it in dispose()', 'Reset it', 'Nothing'],
      'answer': 'Cancel it in dispose()',
    },
    {
      'question': 'Which BoxDecoration property creates a gradient background?',
      'options': ['background', 'color', 'gradient', 'colors'],
      'answer': 'gradient',
    },
    {
      'question': 'What symbol makes a type nullable in Dart?',
      'options': ['!', '?', '*', '~'],
      'answer': '?',
    },
    {
      'question': 'What symbol asserts a nullable value is NOT null?',
      'options': ['!', '?', '*', '&'],
      'answer': '!',
    },
    {
      'question': 'Which property in InputDecoration adds a border?',
      'options': ['outline', 'border', 'boxBorder', 'inputBorder'],
      'answer': 'border',
    },
    {
      'question': 'What does EdgeInsets.all(16) do?',
      'options': [
        'Adds 16px padding on all sides',
        'Adds 16px margin',
        'Sets width to 16px',
        'Sets height to 16px',
      ],
      'answer': 'Adds 16px padding on all sides',
    },
    {
      'question': 'How do you pass data to a new screen with Navigator.push?',
      'options': [
        'Using global variables',
        'Using constructor parameters',
        'Using setState',
        'Using shared preferences',
      ],
      'answer': 'Using constructor parameters',
    },
    {
      'question': 'What property arranges children in a Column vertically?',
      'options': ['verticalAlignment', 'mainAxisAlignment', 'crossAxisAlignment', 'alignment'],
      'answer': 'mainAxisAlignment',
    },
    {
      'question': 'What widget creates empty space between widgets?',
      'options': ['Space', 'Gap', 'SizedBox', 'Spacer'],
      'answer': 'SizedBox',
    },
    {
      'question': 'Which widget shows a temporary message at the bottom of screen?',
      'options': ['Toast', 'SnackBar', 'Alert', 'Popup'],
      'answer': 'SnackBar',
    },
    {
      'question': 'What is the correct way to get text from a controller?',
      'options': ['controller.value', 'controller.text', 'controller.getText()', 'controller.input'],
      'answer': 'controller.text',
    },
    {
      'question': 'Which method converts a list to DropdownMenuItems?',
      'options': ['forEach', 'convert', 'map', 'transform'],
      'answer': 'map',
    },
    {
      'question': 'What parameter in BoxShadow controls shadow blur?',
      'options': ['blur', 'blurRadius', 'spread', 'radius'],
      'answer': 'blurRadius',
    },
    {
      'question': 'What does const keyword do in Flutter?',
      'options': [
        'Makes variable constant',
        'Creates compile-time constant (improves performance)',
        'Prevents changes',
        'Makes widget static',
      ],
      'answer': 'Creates compile-time constant (improves performance)',
    },
    {
      'question': 'Which widget provides structure with AppBar and Body?',
      'options': ['Container', 'Scaffold', 'MaterialApp', 'Page'],
      'answer': 'Scaffold',
    },
    {
      'question': 'What is the main axis in a Column?',
      'options': ['Horizontal', 'Vertical', 'Diagonal', 'Centered'],
      'answer': 'Vertical',
    },
    {
      'question': 'How do you embed variables in a string?',
      'options': ['+ operator', r'${variable}', 'concat()', 'variable + string'],
      'answer': r'${variable}',
    },
    {
      'question': 'What does the required keyword mean in parameters?',
      'options': [
        'Parameter is optional',
        'Parameter must be provided',
        'Parameter has default value',
        'Parameter is validated',
      ],
      'answer': 'Parameter must be provided',
    },
  ];
  void answerQuestion(String selectedAnswer) {
    String correctAnswer = questions[currentQuestionIndex]['answer'] as String;
    if (selectedAnswer == correctAnswer) {
      score++;
    }
    setState(() {
      currentQuestionIndex++;
    });

    // Navigate to results screen when quiz is complete
    if (currentQuestionIndex >= questions.length) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => ResultsScreen(
            score: score,
            totalQuestions: questions.length,
            timeElapsed: _timeElapsed,
            playerName: widget.playerName,
          ),
        ),
      );
    }
  }

  void resetQuiz() {
    setState(() {
      currentQuestionIndex = 0;
      score = 0;
    });
  }

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        _timeElapsed++;
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('${widget.playerName} - ${widget.difficulty} - Time: $_timeElapsed s'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Question ${currentQuestionIndex + 1}/${questions.length}',
              style: const TextStyle(fontSize: 18, color: Colors.grey),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 10),
            Text(
              questions[currentQuestionIndex]['question'] as String,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            ...(questions[currentQuestionIndex]['options'] as List<String>).map(
              (option) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.deepPurple.withValues(alpha: 0.2),
                          blurRadius: 5,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: ElevatedButton(
                      onPressed: () => answerQuestion(option),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.all(16),
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.deepPurple,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                          side: const BorderSide(color: Colors.deepPurple, width: 2),
                        ),
                      ),
                      child: Text(
                        option,
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                );
              },
            ).toList(),
          ],
        ),
      ),
    );
  }
}
