import 'package:flutter/material.dart';

class HintCard extends StatelessWidget {
  final String hintText;

  const HintCard({
    Key? key,
    required this.hintText,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: const ShapeDecoration(
        color: Color(0x33EEECFD),
        shape: RoundedRectangleBorder(
          side: BorderSide(
            width: 4,
            color: Color(0xFF7F77DD),
          ),
          borderRadius: BorderRadius.only(
            topRight: Radius.circular(24),
            bottomRight: Radius.circular(24),
          ),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Text('💡', style: TextStyle(fontSize: 12)),
              SizedBox(width: 6),
              Text(
                'Hint',
                style: TextStyle(
                  color: Color(0xFF3C3489),
                  fontSize: 12,
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            hintText,
            style: const TextStyle(
              color: Color(0xFF949494),
              fontSize: 12,
              fontFamily: 'Inter',
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }
}
