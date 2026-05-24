import 'package:flutter/material.dart';

class SessionActionButtons extends StatelessWidget {
  final VoidCallback onRetry;
  final VoidCallback onBackToLessons;

  const SessionActionButtons({
    Key? key,
    required this.onRetry,
    required this.onBackToLessons,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // "Retry to improve" button with gradient
        GestureDetector(
          onTap: onRetry,
          child: Container(
            width: double.infinity,
            height: 48,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF7F77DD), Color(0xFF534AB7)],
              ),
              borderRadius: BorderRadius.circular(24),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x4C7F77DD),
                  blurRadius: 12,
                  offset: Offset(0, 4),
                )
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(Icons.refresh_rounded, color: Colors.white, size: 18),
                SizedBox(width: 8),
                Text(
                  'Yaxshilash uchun qayta urinish',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),

        // "Back to lessons" button outlined
        GestureDetector(
          onTap: onBackToLessons,
          child: Container(
            width: double.infinity,
            height: 48,
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: const Color(0xFFE8E8E8)),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(Icons.arrow_back, color: Color(0xFF949494), size: 16),
                SizedBox(width: 8),
                Text(
                  'Darslarga qaytish',
                  style: TextStyle(
                    color: Color(0xFF949494),
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
