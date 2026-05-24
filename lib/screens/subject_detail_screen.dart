import 'package:flutter/material.dart';
import '../models/subject.dart';
import 'lesson_detail_screen.dart';

class SubjectDetailScreen extends StatefulWidget {
  final Subject subject;
  final Function(String, double) onProgressChanged;

  const SubjectDetailScreen({
    Key? key,
    required this.subject,
    required this.onProgressChanged,
  }) : super(key: key);

  @override
  State<SubjectDetailScreen> createState() => _SubjectDetailScreenState();
}

class _SubjectDetailScreenState extends State<SubjectDetailScreen> {
  String _activeTab = 'all'; // 'all', 'unstarted', 'completed'

  @override
  Widget build(BuildContext context) {
    // Determine color schemes based on the selected subject
    List<Color> gradientColors;
    Color iconColor;
    IconData iconData;
    Color subtitleColor = const Color(0xFFC5C0FF);

    switch (widget.subject.colorScheme) {
      case 'green':
        gradientColors = [const Color(0xFF1D9E75), const Color(0xFF0F6E56)];
        iconColor = const Color(0xFF1D9E75);
        iconData = Icons.science_outlined;
        subtitleColor = const Color(0xFFA6E2CD);
        break;
      case 'orange':
        gradientColors = [const Color(0xFFD85A30), const Color(0xFF993C1D)];
        iconColor = const Color(0xFFD85A30);
        iconData = Icons.menu_book_outlined;
        subtitleColor = const Color(0xFFF7C2B2);
        break;
      case 'blue':
        gradientColors = [const Color(0xFF378ADD), const Color(0xFF185FA5)];
        iconColor = const Color(0xFF378ADD);
        iconData = Icons.language_outlined;
        subtitleColor = const Color(0xFFC4E0FB);
        break;
      case 'purple':
      default:
        gradientColors = [const Color(0xFF574EB1), const Color(0xFF7067CC)];
        iconColor = const Color(0xFF7067CC);
        iconData = Icons.calculate_outlined;
        subtitleColor = const Color(0xFFC5C0FF);
        break;
    }

    // Dynamic lessons database tailored to the subject to make it super immersive
    final List<Map<String, dynamic>> allLessons = _getLessonsForSubject(widget.subject.id);

    // Apply filtering tab state
    final filteredLessons = allLessons.where((lesson) {
      if (_activeTab == 'unstarted') {
        return lesson['status'] == 'not_started';
      } else if (_activeTab == 'completed') {
        return lesson['status'] == 'completed';
      }
      return true;
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFFCF8FF),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header navigation row with standard back arrow
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Color(0xFF1C1B21), size: 20),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      'Ortga',
                      style: TextStyle(
                        color: Color(0xFF1C1B21),
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),

              // Hero Category Card
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 12.0),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  clipBehavior: Clip.antiAlias,
                  decoration: ShapeDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                      colors: gradientColors,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    shadows: const [
                      BoxShadow(
                        color: Color(0x0F000000),
                        blurRadius: 8,
                        offset: Offset(0, 2),
                        spreadRadius: 0,
                      )
                    ],
                  ),
                  child: Column(
                    children: [
                      // Sub-header Row with Custom floating white icon
                      Row(
                        children: [
                          Container(
                            width: 48,
                            height: 48,
                            decoration: ShapeDecoration(
                              color: Colors.white.withValues(alpha: 0.10),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(9999),
                              ),
                            ),
                            child: Center(
                              child: Icon(
                                iconData,
                                color: Colors.white,
                                size: 24,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  widget.subject.title,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 28,
                                    fontFamily: 'Inter',
                                    fontWeight: FontWeight.w700,
                                    height: 1.29,
                                  ),
                                ),
                                Text(
                                  'Asosiy fan',
                                  style: TextStyle(
                                    color: subtitleColor,
                                    fontSize: 16,
                                    fontFamily: 'Inter',
                                    fontWeight: FontWeight.w400,
                                    height: 1.50,
                                  ),
                                ),
                              ],
                            ),
                          )
                        ],
                      ),
                      const SizedBox(height: 20),

                      // Metric Grid Details Container
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(12),
                        decoration: ShapeDecoration(
                          color: const Color(0x19FCF8FF),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Jarayon',
                                  style: TextStyle(
                                    color: subtitleColor,
                                    fontSize: 13,
                                    fontFamily: 'Inter',
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '${(widget.subject.progress * 100).toInt()}%',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 22,
                                    fontFamily: 'Inter',
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                            Container(
                              width: 1,
                              height: 40,
                              color: subtitleColor.withValues(alpha: 0.30),
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Umumiy dars',
                                  style: TextStyle(
                                    color: subtitleColor,
                                    fontSize: 13,
                                    fontFamily: 'Inter',
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '${widget.subject.lessons * 2}',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 22,
                                    fontFamily: 'Inter',
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                            Container(
                              width: 1,
                              height: 40,
                              color: subtitleColor.withValues(alpha: 0.30),
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  'Songi faollik',
                                  style: TextStyle(
                                    color: subtitleColor,
                                    fontSize: 13,
                                    fontFamily: 'Inter',
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                const Text(
                                  'Bugun',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontFamily: 'Inter',
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Filter Category Tab Pill Sliders
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 12.0),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _buildPillTab('all', 'Barchasi (All)'),
                      const SizedBox(width: 8),
                      _buildPillTab('unstarted', 'Boshlanmagan (Not started)'),
                      const SizedBox(width: 8),
                      _buildPillTab('completed', 'Tugallangan (Completed)'),
                    ],
                  ),
                ),
              ),

              // THIS WEEK Section Header
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 8.0),
                child: Text(
                  'SHU HAFTA (THIS WEEK)',
                  style: TextStyle(
                    color: Color(0xFF787583),
                    fontSize: 12,
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.8,
                  ),
                ),
              ),

              // High-fidelity Listings of Lessons
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: filteredLessons.isEmpty
                    ? Container(
                  padding: const EdgeInsets.all(24),
                  width: double.infinity,
                  alignment: Alignment.center,
                  child: const Text(
                    'Ushbu ruknda darslar topilmadi.',
                    style: TextStyle(color: Colors.grey, fontSize: 13),
                  ),
                )
                    : Column(
                  children: filteredLessons.map((lesson) {
                    final bool isNotStarted = lesson['status'] == 'not_started';
                    final bool hasBadge = lesson['today_badge'] == true;

                    return Container(
                      margin: const EdgeInsets.only(bottom: 14),
                      width: double.infinity,
                      decoration: ShapeDecoration(
                        color: const Color(0xFFFCF8FF),
                        shape: RoundedRectangleBorder(
                          side: BorderSide(
                            width: lesson['status'] == 'in_progress' ? 3 : 1,
                            color: lesson['status'] == 'in_progress'
                                ? const Color(0xFF7067CC)
                                : const Color(0x33C8C4D4),
                          ),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        shadows: const [
                          BoxShadow(
                            color: Color(0x06000000),
                            blurRadius: 6,
                            offset: Offset(0, 1),
                          )
                        ],
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Stack(
                          children: [
                            // Content Column
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        lesson['title'],
                                        style: const TextStyle(
                                          color: Color(0xFF1C1B21),
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                          letterSpacing: -0.2,
                                        ),
                                      ),
                                      const SizedBox(height: 6),
                                      Text(
                                        isNotStarted
                                            ? 'Boshlanmagan (Not started)'
                                            : lesson['status'] == 'completed'
                                            ? 'Yakunlandi (Completed)'
                                            : 'Jarayonda (In progress)',
                                        style: TextStyle(
                                          color: isNotStarted
                                              ? const Color(0xFF474552)
                                              : const Color(0xFF7067CC),
                                          fontWeight: FontWeight.w600,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 8),
                                // Flat outline action button
                                GestureDetector(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => LessonDetailScreen(
                                          subject: widget.subject,
                                          lessonTitle: lesson['title'],
                                          onProgressChanged: widget.onProgressChanged,
                                        ),
                                      ),
                                    );
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                                    decoration: ShapeDecoration(
                                      color: lesson['status'] == 'in_progress'
                                          ? const Color(0xFF7067CC)
                                          : Colors.transparent,
                                      shape: RoundedRectangleBorder(
                                        side: const BorderSide(
                                          width: 1.5,
                                          color: Color(0xFF7067CC),
                                        ),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                    ),
                                    child: Text(
                                      lesson['status'] == 'in_progress'
                                          ? 'Davom etish'
                                          : lesson['status'] == 'completed'
                                          ? 'Qayta Korish'
                                          : 'Qani boshlaymiz',
                                      style: TextStyle(
                                        color: lesson['status'] == 'in_progress'
                                            ? Colors.white
                                            : const Color(0xFF7067CC),
                                        fontWeight: FontWeight.bold,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                )
                              ],
                            ),

                            // Top right badge "BUGUN"
                            if (hasBadge)
                              Positioned(
                                right: 0,
                                top: 0,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFBA1A1A),
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: const Text(
                                    'BUGUN',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 8,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPillTab(String tabId, String label) {
    bool isSelected = _activeTab == tabId;
    return GestureDetector(
      onTap: () {
        setState(() {
          _activeTab = tabId;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: ShapeDecoration(
          color: isSelected ? const Color(0xFF574EB1) : const Color(0xFFF0ECF5),
          shape: RoundedRectangleBorder(
            side: BorderSide(
              width: 1,
              color: isSelected ? Colors.transparent : const Color(0xFFC8C4D4),
            ),
            borderRadius: BorderRadius.circular(9999),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : const Color(0xFF1C1B21),
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  // Interactive local lesson trigger to increment main dashboard progress!
  void _simulateLessonProgress(Map<String, dynamic> lesson) {
    double oldProgress = widget.subject.progress;
    double newProgress = oldProgress + 0.15;
    if (newProgress > 1.0) {
      newProgress = 1.0;
    }
    // Call main tab controller update state
    widget.onProgressChanged(widget.subject.id, double.parse(newProgress.toStringAsFixed(2)));

    // Interactive Scaffold messenger to show feedback
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('"${lesson['title']}" lesson interaction! Overall Subject progress now at ${(newProgress * 100).toInt()}% done.'),
        duration: const Duration(seconds: 2),
        backgroundColor: const Color(0xFF7067CC),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  List<Map<String, dynamic>> _getLessonsForSubject(String id) {
    if (id == 'math') {
      return [
        {
          'title': 'Advanced Multiplication',
          'status': 'not_started',
          'today_badge': true,
        },
        {
          'title': 'Introduction to Fractions',
          'status': 'in_progress',
          'today_badge': false,
        },
        {
          'title': 'Basic Addition & Subtraction',
          'status': 'completed',
          'today_badge': false,
        }
      ];
    } else if (id == 'science') {
      return [
        {
          'title': 'Photosynthesis and Plants',
          'status': 'in_progress',
          'today_badge': true,
        },
        {
          'title': 'Solar System & Gravity',
          'status': 'not_started',
          'today_badge': false,
        },
        {
          'title': 'Water Cycle & Weather',
          'status': 'completed',
          'today_badge': false,
        }
      ];
    } else if (id == 'uzbek' || id == 'uzbek-2') {
      return [
        {
          'title': 'Adabiyot va She\'riyat',
          'status': 'completed',
          'today_badge': false,
        },
        {
          'title': 'Imlo qoidalari darsi',
          'status': 'completed',
          'today_badge': false,
        }
      ];
    } else {
      return [
        {
          'title': 'English Vocabulary Basics',
          'status': 'in_progress',
          'today_badge': true,
        },
        {
          'title': 'Present Continuous Tense',
          'status': 'not_started',
          'today_badge': false,
        }
      ];
    }
  }
}
