import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  final int level;
  final String studentName;
  final int subjectsCount;

  const ProfileScreen({
    Key? key,
    required this.level,
    required this.studentName,
    required this.subjectsCount,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20.0),
      children: [
        // Rounded avatar with premium badge overlay
        Center(
          child: Stack(
            children: [
              const CircleAvatar(
                radius: 44,
                backgroundColor: Color(0xFF7067CC),
                child: CircleAvatar(
                  radius: 41,
                  backgroundColor: Colors.white,
                  child: Icon(
                    Icons.person_outline_rounded,
                    size: 40,
                    color: Color(0xFF7067CC),
                  ),
                ),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.all(2),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: const CircleAvatar(
                    radius: 10,
                    backgroundColor: Color(0xFF83F5C6),
                    child: Icon(
                      Icons.check,
                      size: 12,
                      color: Color(0xFF0F6E56),
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
        const SizedBox(height: 14),

        // Custom name and Subtitle descriptions
        Center(
          child: Column(
            children: [
              Text(
                studentName,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  letterSpacing: -0.3,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                'Student Level $level Scholar',
                style: const TextStyle(
                  color: Color(0xFF7067CC),
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 28),

        const Text(
          'Academic Stats',
          style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),

        // Grid details of learning totals
        Row(
          children: [
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFFCF8FF),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0x197067CC)),
                ),
                child: Column(
                  children: [
                    const Text(
                      'Total Subjects',
                      style: TextStyle(fontSize: 11, color: Colors.grey),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '$subjectsCount Active',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF7067CC),
                      ),
                    )
                  ],
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFFCF8FF),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0x197067CC)),
                ),
                child: Column(
                  children: [
                    const Text(
                      'Milestones',
                      style: TextStyle(fontSize: 11, color: Colors.grey),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      '12 Completed',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF7067CC),
                      ),
                    )
                  ],
                ),
              ),
            )
          ],
        ),
        const SizedBox(height: 24),

        const Text(
          'Preferences',
          style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),

        // Preference item list
        Card(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: Column(
            children: [
              ListTile(
                leading: const Icon(Icons.notifications_active_outlined, color: Color(0xFF7067CC)),
                title: const Text('Study Reminders', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500)),
                subtitle: const Text('Daily push alerts at 5:00 PM', style: TextStyle(fontSize: 11)),
                trailing: Switch(
                  value: true,
                  activeColor: const Color(0xFF7067CC),
                  onChanged: (v) {},
                ),
              ),
              const Divider(height: 1),
              const ListTile(
                leading: Icon(Icons.language_outlined, color: Color(0xFF7067CC)),
                title: Text('Language (Til)', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500)),
                subtitle: Text("O'zbekcha / English", style: TextStyle(fontSize: 11)),
                trailing: Icon(Icons.chevron_right, size: 20),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
