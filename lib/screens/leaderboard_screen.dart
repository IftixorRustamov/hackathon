import 'package:flutter/material.dart';

class LeaderboardScreen extends StatelessWidget {
  final int level;
  final String studentName;

  const LeaderboardScreen({
    Key? key,
    required this.level,
    required this.studentName,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Top Scholars',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              letterSpacing: -0.4,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Compete with classmates to top the weekly leaderboard!',
            style: TextStyle(color: Colors.grey, fontSize: 13),
          ),
          const SizedBox(height: 20),

          // High-fidelity Podium Visualizer elements
          SizedBox(
            height: 180,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                // Rank 2: Jasur
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      const CircleAvatar(
                        radius: 22,
                        backgroundColor: Color(0x197067CC),
                        child: Text('🇺🇿', style: TextStyle(fontSize: 14)),
                      ),
                      const SizedBox(height: 5),
                      const Text(
                        'Jasur',
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const Text('LVL 5', style: TextStyle(color: Colors.grey, fontSize: 10)),
                      const SizedBox(height: 8),
                      Container(
                        height: 55,
                        decoration: const BoxDecoration(
                          color: Color(0xFFE2E0FD),
                          borderRadius: BorderRadius.vertical(top: Radius.circular(10)),
                        ),
                        child: const Center(
                          child: Text(
                            '2nd',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF7067CC),
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                ),
                const SizedBox(width: 10),

                // Rank 1: Shaxlo
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      const CircleAvatar(
                        radius: 28,
                        backgroundColor: Colors.amber,
                        child: Text('👑', style: TextStyle(fontSize: 18)),
                      ),
                      const SizedBox(height: 5),
                      const Text(
                        'Shaxlo',
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const Text(
                        'LVL 8',
                        style: TextStyle(
                          color: Colors.amber,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        height: 85,
                        decoration: const BoxDecoration(
                          color: Color(0xFF7067CC),
                          borderRadius: BorderRadius.vertical(top: Radius.circular(10)),
                        ),
                        child: const Center(
                          child: Text(
                            '1st',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              fontSize: 15,
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                ),
                const SizedBox(width: 10),

                // Rank 3: Active Student (You!)
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      const CircleAvatar(
                        radius: 20,
                        backgroundColor: Color(0x117067CC),
                        child: Text('🎓', style: TextStyle(fontSize: 12)),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        studentName,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 11,
                          color: Color(0xFF7067CC),
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text('LVL $level', style: const TextStyle(color: Colors.grey, fontSize: 10)),
                      const SizedBox(height: 8),
                      Container(
                        height: 40,
                        decoration: const BoxDecoration(
                          color: Color(0xFFF1F0FE),
                          borderRadius: BorderRadius.vertical(top: Radius.circular(10)),
                        ),
                        child: const Center(
                          child: Text(
                            '3rd',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF9E95EE),
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Detailed Table rankings list
          Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            elevation: 1,
            shadowColor: Colors.black12,
            child: ListView(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                _buildLeaderTile('1', 'Shaxlo Karimova', 'LVL 8', '1,420 XP', false),
                const Divider(height: 1),
                _buildLeaderTile('2', 'Jasur Rustamov', 'LVL 5', '1,105 XP', false),
                const Divider(height: 1),
                _buildLeaderTile('3', '$studentName (Siz)', 'LVL $level', '940 XP', true),
                const Divider(height: 1),
                _buildLeaderTile('4', 'Bobur Solihov', 'LVL 3', '810 XP', false),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildLeaderTile(String rank, String name, String lvl, String xp, bool isMe) {
    return ListTile(
      tileColor: isMe ? const Color(0x0C7067CC) : Colors.transparent,
      leading: CircleAvatar(
        radius: 13,
        backgroundColor: isMe ? const Color(0xFF7067CC) : Colors.grey.shade100,
        child: Text(
          rank,
          style: TextStyle(
            color: isMe ? Colors.white : Colors.black87,
            fontSize: 11,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      title: Text(
        name,
        style: TextStyle(
          fontWeight: isMe ? FontWeight.bold : FontWeight.normal,
          fontSize: 13,
        ),
      ),
      subtitle: Text(lvl, style: const TextStyle(fontSize: 10)),
      trailing: Text(
        xp,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          color: Color(0xFF7067CC),
          fontSize: 12,
        ),
      ),
    );
  }
}
