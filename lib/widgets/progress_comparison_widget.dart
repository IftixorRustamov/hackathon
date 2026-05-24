import 'package:flutter/material.dart';

class ProgressComparisonWidget extends StatelessWidget {
  const ProgressComparisonWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0x66ECFCF4),
        border: Border.all(color: const Color(0x33639821)),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Text('📈', style: TextStyle(fontSize: 12)),
              SizedBox(width: 6),
              Text(
                'SIZNING RIVOJINGIZ',
                style: TextStyle(
                  color: Color(0xFF639922),
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.5,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                'Avvalgi natija: 70% (⭐⭐)',
                style: TextStyle(
                  color: Colors.black87,
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                'Ushbu urinish: 90% (⭐⭐⭐)',
                style: TextStyle(
                  color: Colors.black87,
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          const Divider(color: Color(0x1A639922), height: 1),
          const SizedBox(height: 6),
          Row(
            children: const [
              Text(
                '↗   ',
                style: TextStyle(
                  color: Color(0xFF639922),
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
              Expanded(
                child: Text(
                  '+20% yaxshilanish — Baranalla! 💪',
                  style: TextStyle(
                    color: Color(0xFF639922),
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
