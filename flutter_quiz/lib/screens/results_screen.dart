import 'package:flutter/material.dart';
import '../utils/constants.dart';

/// Results screen showing quiz performance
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
          padding: const EdgeInsets.all(AppConstants.paddingLarge),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.emoji_events,
                size: AppConstants.iconSizeLarge,
                color: AppConstants.trophyColor,
              ),
              const SizedBox(height: AppConstants.paddingXLarge),
              Text(
                'Congratulations, $playerName!',
                style: const TextStyle(
                  fontSize: AppConstants.fontSizeXXLarge,
                  fontWeight: FontWeight.bold,
                  color: AppConstants.primaryColor,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppConstants.paddingLarge),
              Text(
                '$score / $totalQuestions',
                style: const TextStyle(
                  fontSize: AppConstants.fontSizeXXXLarge,
                  fontWeight: FontWeight.bold,
                  color: AppConstants.primaryColor,
                ),
              ),
              Text(
                '$percentage% Correct',
                style: TextStyle(
                  fontSize: AppConstants.fontSizeLarge,
                  color: Colors.grey[600],
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'Time: ${timeElapsed}s',
                style: TextStyle(
                  fontSize: AppConstants.fontSizeMedium,
                  color: Colors.grey[600],
                ),
              ),
              const SizedBox(height: 40),
              ElevatedButton.icon(
                onPressed: () => _returnToHome(context),
                icon: const Icon(Icons.home),
                label: const Text('Back to Home'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppConstants.paddingXLarge,
                    vertical: 15,
                  ),
                  backgroundColor: AppConstants.primaryColor,
                  foregroundColor: Colors.white,
                  textStyle: const TextStyle(
                    fontSize: AppConstants.fontSizeMedium,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _returnToHome(BuildContext context) {
    Navigator.pop(context);
  }
}
