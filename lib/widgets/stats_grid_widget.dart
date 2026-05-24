import 'package:flutter/material.dart';

class StatsGridWidget extends StatelessWidget {
  const StatsGridWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xFFE8E8E8)),
        borderRadius: BorderRadius.circular(24),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(child: _buildStatItem('ANIQLIK', '90%', const Color(0xFF639922))),
              Container(width: 1, height: 48, color: const Color(0xFFE8E8E8)),
              Expanded(child: _buildStatItem('TOʻGʻRI', '9 / 10', Colors.black87)),
            ],
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 8.0),
            child: Divider(color: Color(0xFFE8E8E8), height: 1),
          ),
          Row(
            children: [
              Expanded(child: _buildStatItem('ENG YAXSHI SERIYA', '🔥 7', const Color(0xFFE17100))),
              Container(width: 1, height: 48, color: const Color(0xFFE8E8E8)),
              Expanded(child: _buildStatItem('TEZLIK BONUSI', '+15 XP', const Color(0xFF7F77DD))),
            ],
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 8.0),
            child: Divider(color: Color(0xFFE8E8E8), height: 1),
          ),
          Row(
            children: [
              Expanded(child: _buildStatItem('MUKAMMAL JONLAR', '❤️ +10 XP', const Color(0xFFFA2B36))),
              Container(width: 1, height: 48, color: const Color(0xFFE8E8E8)),
              Expanded(child: _buildStatItem('KETGAN VAQT', '4:32', const Color(0xFF949494))),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String label, String value, Color valueColor) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 4.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: Color(0xFF949494),
              fontSize: 10,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              color: valueColor,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
