import 'package:flutter/material.dart';

class StarsRatingWidget extends StatelessWidget {
  const StarsRatingWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Icon(Icons.star_rounded, color: Color(0xFFFFB900), size: 36),
            SizedBox(width: 4),
            Icon(Icons.star_rounded, color: Color(0xFFFFB900), size: 40),
            SizedBox(width: 4),
            Icon(Icons.star_rounded, color: Color(0xFFFFB900), size: 36),
          ],
        ),
        const SizedBox(height: 6),
        const Text(
          'MUKAMMAL 3-YULDUZLI NATIJA!',
          style: TextStyle(
            color: Color(0xFF963B00),
            fontSize: 11,
            fontFamily: 'Inter',
            fontWeight: FontWeight.w800,
            letterSpacing: 0.5,
          ),
        ),
      ],
    );
  }
}
