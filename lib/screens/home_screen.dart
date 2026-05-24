import 'package:flutter/material.dart';
import '../models/subject.dart';
import '../widgets/subject_card.dart';
import 'subject_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  final int level;
  final String studentName;
  final List<Subject> subjects;
  final Function(String, double) onProgressChanged;

  const HomeScreen({
    Key? key,
    required this.level,
    required this.studentName,
    required this.subjects,
    required this.onProgressChanged,
  }) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _searchQuery = '';

  @override
  Widget build(BuildContext context) {
    // Filtered subjects list
    final filtered = widget.subjects.where((sub) {
      return sub.title.toLowerCase().contains(_searchQuery.toLowerCase());
    }).toList();

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Greeting Header row with Avatar LVL Badge
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  'Salom, ${widget.studentName}!',
                  style: const TextStyle(
                    color: Color(0xFF1C1B21),
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    letterSpacing: -0.5,
                  ),
                ),
              ),
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFFFCF8FF),
                  border: Border.all(
                    color: const Color(0xFF7067CC),
                    width: 2,
                  ),
                ),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        'LVL',
                        style: TextStyle(
                          color: Color(0xFF7067CC),
                          fontSize: 8,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        '${widget.level}',
                        style: const TextStyle(
                          color: Color(0xFF7067CC),
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Google/Apple styled Search bar
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
            decoration: BoxDecoration(
              color: const Color(0xFFFCF8FF),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: const Color(0x33C8C4D4),
                width: 1,
              ),
            ),
            child: Row(
              children: [
                const Icon(Icons.search, color: Color(0x99474552), size: 20),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    onChanged: (val) {
                      setState(() {
                        _searchQuery = val;
                      });
                    },
                    decoration: const InputDecoration(
                      hintText: 'Darslar yoki fanlarni qidirish...',
                      border: InputBorder.none,
                      hintStyle: TextStyle(
                        color: Color(0x99474552),
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),
                if (_searchQuery.isNotEmpty)
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        _searchQuery = '';
                      });
                    },
                    child: const Icon(Icons.clear, color: Color(0x99474552), size: 16),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Main Section Title Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Sizning fanlaringiz',
                style: TextStyle(
                  color: Color(0xFF1C1B21),
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  letterSpacing: -0.2,
                ),
              ),
              Text(
                '${filtered.length} ta fan',
                style: const TextStyle(
                  color: Colors.grey,
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // High fidelity vertical listing of full cards matching your style
          Expanded(
            child: filtered.isEmpty
                ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.info_outline, size: 40, color: Colors.grey.shade300),
                  const SizedBox(height: 8),
                  const Text(
                    'Qidiruvga mos keladigan fan topilmadi',
                    style: TextStyle(color: Colors.grey, fontSize: 13),
                  ),
                ],
              ),
            )
                : GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 14,
                mainAxisSpacing: 14,
                childAspectRatio: 1.0,
              ),
              itemCount: filtered.length,
              itemBuilder: (context, index) {
                final sub = filtered[index];
                return SubjectCard(
                  subject: sub,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => SubjectDetailScreen(
                          subject: sub,
                          onProgressChanged: widget.onProgressChanged,
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
