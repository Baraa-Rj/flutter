import 'package:flutter/material.dart';
import '../utils/constants.dart';

/// Styled answer button with BoxDecoration
class StyledAnswerButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;

  const StyledAnswerButton({
    super.key,
    required this.text,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppConstants.paddingSmall),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppConstants.borderRadiusMedium),
          boxShadow: [AppConstants.lightShadow],
        ),
        child: ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.all(AppConstants.paddingMedium),
            backgroundColor: Colors.white,
            foregroundColor: AppConstants.primaryColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppConstants.borderRadiusMedium),
              side: const BorderSide(
                color: AppConstants.primaryColor,
                width: 2,
              ),
            ),
          ),
          child: Text(
            text,
            style: const TextStyle(
              fontSize: AppConstants.fontSizeSmall,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}
