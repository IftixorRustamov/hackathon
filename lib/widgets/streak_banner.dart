import 'package:flutter/material.dart';

class StreakBanner extends StatelessWidget {
  final int streak;

  const StreakBanner({
    Key? key,
    required this.streak,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (streak <= 0) return const SizedBox.shrink();
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: ShapeDecoration(
        gradient: const LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [Color(0xFFFEF3C6), Color(0xFFFDE585)],
        ),
        shape: RoundedRectangleBorder(
          side: const BorderSide(
            width: 1,
            color: Color(0xFFFFD22F),
          ),
          borderRadius: BorderRadius.circular(30),
        ),
        shadows: const [
          BoxShadow(
            color: Color(0x26BA7517),
            blurRadius: 10,
            offset: Offset(0, 4),
          )
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            '🔥',
            style: TextStyle(fontSize: 12),
          ),
          const SizedBox(width: 6),
          Text(
            'STREAK ×$streak — BONUS +2 XP!',
            style: const TextStyle(
              color: Color(0xFF7A3206),
              fontSize: 11,
              fontFamily: 'Inter',
              fontWeight: FontWeight.w800,
              letterSpacing: 0.28,
            ),
          ),
        ],
      ),
    );
  }
}
