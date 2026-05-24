import 'package:flutter/material.dart';

class QuizOptionCard extends StatelessWidget {
  final String label;
  final String text;
  final bool isSelected;
  final bool isCorrect;
  final bool isWrong;
  final bool questionAnswered;
  final VoidCallback onTap;

  const QuizOptionCard({
    Key? key,
    required this.label,
    required this.text,
    required this.isSelected,
    required this.isCorrect,
    required this.isWrong,
    required this.questionAnswered,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Default style values
    Color itemBg = Colors.white;
    Color letterBg = const Color(0xFFE8E8E8);
    Color letterText = const Color(0xFF949494);
    Color optionText = Colors.black;
    BorderSide border = const BorderSide(color: Color(0xFFE8E8E8), width: 1);
    Widget? statusWidget;

    if (questionAnswered) {
      if (isCorrect) {
        // Green Style for correct answers
        itemBg = const Color(0xFFECFDF5);
        letterBg = const Color(0xFF639922);
        letterText = Colors.white;
        optionText = const Color(0xFF639922);
        border = const BorderSide(color: Color(0xFF639922), width: 2);
        statusWidget = Container(
          width: 20,
          height: 20,
          decoration: const BoxDecoration(
            color: Color(0xFF639922),
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: const Icon(Icons.check_rounded, color: Colors.white, size: 12),
        );
      } else if (isSelected && isWrong) {
        // Red style for picked wrong answer
        itemBg = const Color(0xFFFEF2F2);
        letterBg = const Color(0xFFFA2B36);
        letterText = Colors.white;
        optionText = const Color(0xFFC10007);
        border = const BorderSide(color: Color(0xFFFA2B36), width: 2);
        statusWidget = Container(
          width: 20,
          height: 20,
          decoration: const BoxDecoration(
            color: Color(0xFFFA2B36),
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: const Icon(Icons.close_rounded, color: Colors.white, size: 12),
        );
      }
    } else if (isSelected) {
      border = const BorderSide(color: Color(0xFF7F77DD), width: 2);
    }

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(14),
        decoration: ShapeDecoration(
          color: itemBg,
          shape: RoundedRectangleBorder(
            side: border,
            borderRadius: BorderRadius.circular(24),
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: letterBg,
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: Text(
                label,
                style: TextStyle(
                  color: letterText,
                  fontSize: 12,
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                text,
                style: TextStyle(
                  color: optionText,
                  fontSize: 14,
                  fontFamily: 'Inter',
                  fontWeight: isSelected || (isCorrect && questionAnswered)
                      ? FontWeight.bold
                      : FontWeight.w500,
                ),
              ),
            ),
            if (statusWidget != null) statusWidget,
          ],
        ),
      ),
    );
  }
}
