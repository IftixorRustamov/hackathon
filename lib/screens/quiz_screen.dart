import 'package:flutter/material.dart';
import '../models/subject.dart';
import '../widgets/streak_banner.dart';
import '../widgets/quiz_option_card.dart';
import '../widgets/hint_card.dart';
import 'session_complete_screen.dart';

class QuizScreen extends StatefulWidget {
  final Subject subject;
  final Function(String, double) onProgressChanged;

  const QuizScreen({
    Key? key,
    required this.subject,
    required this.onProgressChanged,
  }) : super(key: key);

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _currentQuestionIndex = 4; // Question 5 of 10
  final int _totalQuestions = 10;
  int _hearts = 2; // Two active, one empty matching ❤️ ❤️ 🖤
  int _streak = 3; // Streak x3
  int _xpBonus = 40;
  bool _hintRevealed = true;
  int? _selectedAnswerIndex; // To hold currently picked option index
  bool _questionAnswered = true; // True to match screenshot initial states
  int _selectedIndexForScreenshot = 2; // Index C (0.50) is red/incorrect, B (0.75) is correct green!

  // Custom quiz questions bank
  final List<Map<String, dynamic>> _questions = [
    {
      'question': '½ kasri oʻnli kasr koʻrinishida qanday yoziladi?',
      'options': ['0.12', '0.50', '0.25', '1.2'],
      'correctIndex': 1,
      'hint': 'Suratni maxrajga boʻling: 1 ÷ 2 = 0.50',
    },
    {
      'question': 'Quyidagi ifodani hisoblang: (2 + 3) × 4 - 5',
      'options': ['15', '20', '11', '25'],
      'correctIndex': 0,
      'hint': 'Amallar tartibiga rioya qiling. Avval qavs ichi: 2 + 3 = 5, keyin koʻpaytirish.',
    },
    {
      'question': 'Yassi uchburchakning burchaklari yigʻindisi nechaga teng?',
      'options': ['90°', '360°', '180°', '270°'],
      'correctIndex': 2,
      'hint': 'Uchburchakning ichki burchaklari yigʻindisi har doim toʻgʻri chiziq burchagiga (180°) teng.',
    },
    {
      'question': 'Qaysi kasr 4/16 ga teng kuchli (ekvivalent)?',
      'options': ['1/2', '1/4', '1/8', '2/3'],
      'correctIndex': 1,
      'hint': 'Surat va maxrajni ularning eng katta umumiy boʻluvchisiga (4) boʻling.',
    },
    {
      'question': '¾ kasri oʻnli kasr koʻrinishida qanday yoziladi?',
      'options': ['0.34', '0.75', '0.50', '3.4'],
      'correctIndex': 1,
      'hint': 'Suratni maxrajga boʻling: 3 ÷ 4 = 0.75',
    },
    {
      'question': '144 ning kvadrat ildizi nechaga teng?',
      'options': ['10', '12', '14', '16'],
      'correctIndex': 1,
      'hint': 'Kvadrat shaklida koʻpaytirilganda 144 ga teng boʻladigan musbat sonni toping.',
    },
    {
      'question': 'Tenglamani yeching: 3x + 7 = 22',
      'options': ['3', '4', '5', '6'],
      'correctIndex': 2,
      'hint': 'Tenglikning har ikki qismidan 7 ni ayiring (3x = 15), keyin 3 ga boʻling.',
    },
    {
      'question': '150 ning 20% i nechaga teng?',
      'options': ['20', '30', '40', '50'],
      'correctIndex': 1,
      'hint': '150 ni 0.20 ga koʻpaytiring yoki 150 ning beshdan bir qismini toping.',
    },
    {
      'question': 'Ulardan qaysi biri tub son hisoblanadi?',
      'options': ['9', '15', '17', '21'],
      'correctIndex': 2,
      'hint': 'Tub son faqat 1 ga va oʻziga boʻlinadi.',
    },
    {
      'question': '5 ning kubi (5³) nechaga teng?',
      'options': ['25', '75', '125', '150'],
      'correctIndex': 2,
      'hint': '5 ni oʻz-oʻziga uch marta koʻpaytiring: 5 × 5 × 5.',
    }
  ];

  @override
  void initState() {
    super.initState();
    // For screenshot fidelity, start with option C selected as incorrect and B showing correct, matching screenshot.
    _selectedAnswerIndex = _selectedIndexForScreenshot;
  }

  void _handleOptionSelect(int index) {
    if (_questionAnswered) return; // Prevent double taps once locked

    setState(() {
      _selectedAnswerIndex = index;
      _questionAnswered = true;

      final current = _questions[_currentQuestionIndex];
      if (index == current['correctIndex']) {
        _streak++;
        _xpBonus += 15;
      } else {
        _hearts = (_hearts > 0) ? _hearts - 1 : 0;
        _streak = 0; // Break streak
      }
    });
  }

  void _resetQuiz() {
    setState(() {
      _currentQuestionIndex = 0;
      _selectedAnswerIndex = null;
      _questionAnswered = false;
      _hintRevealed = false;
      _hearts = 3;
      _streak = 0;
      _xpBonus = 0;
    });
  }

  void _nextQuestion() {
    if (_currentQuestionIndex + 1 < _totalQuestions) {
      setState(() {
        _currentQuestionIndex++;
        _selectedAnswerIndex = null;
        _questionAnswered = false;
        _hintRevealed = false;
      });
    } else {
      // Navigate to premium interactive Session Complete screen!
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => SessionCompleteScreen(
            subject: widget.subject,
            onProgressChanged: widget.onProgressChanged,
            onRetry: _resetQuiz,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final currentQuestion = _questions[_currentQuestionIndex];
    final progressVal = (_currentQuestionIndex + 1) / _totalQuestions;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(64),
        child: Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            border: Border(
              bottom: BorderSide(color: Color(0xFFE8E8E8), width: 1),
            ),
          ),
          child: SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                children: [
                  // Life hearts counter representation (❤️ ❤️ 🖤)
                  Row(
                    children: List.generate(3, (index) {
                      final bool isFull = index < _hearts;
                      return Padding(
                        padding: const EdgeInsets.only(right: 4.0),
                        child: Text(
                          isFull ? '❤️' : '🖤',
                          style: TextStyle(
                            fontSize: 18,
                            color: isFull ? const Color(0xFFFA2B36) : const Color(0xFFE8E8E8).withOpacity(0.4),
                          ),
                        ),
                      );
                    }),
                  ),
                  const Spacer(),
                  // Centered close action button
                  IconButton(
                    icon: const Icon(Icons.close_rounded, color: Colors.black54),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                  ),
                  const Spacer(),
                  // XP Bonus badge container
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: ShapeDecoration(
                      color: const Color(0xFFEEEDFE),
                      shape: RoundedRectangleBorder(
                        side: const BorderSide(
                          width: 1,
                          color: Color(0x197F76DC),
                        ),
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text(
                          '⚡',
                          style: TextStyle(color: Color(0xFFFD9900), fontSize: 14),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '+$_xpBonus XP',
                          style: const TextStyle(
                            color: Color(0xFF3C3489),
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Question Progress top banner
            Container(
              width: double.infinity,
              color: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
              child: Column(
                children: [
                  Text(
                    '${_currentQuestionIndex + 1}-savol, jami $_totalQuestions',
                    style: const TextStyle(
                      color: Color(0xFF949494),
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 6),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(30),
                    child: LinearProgressIndicator(
                      value: progressVal,
                      backgroundColor: const Color(0xFFE8E8E8),
                      valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF7F77DD)),
                      minHeight: 4,
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Dynamic Streak banner - exactly matching high-fidelity "STREAK x3 - BONUS +2 XP!"
                    if (_streak > 0)
                      Center(
                        child: StreakBanner(streak: _streak),
                      ),
                    const SizedBox(height: 18),

                    // Beautiful high-fidelity Question text
                    Text(
                      currentQuestion['question'],
                      style: const TextStyle(
                        color: Colors.black,
                        fontSize: 20,
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w700,
                        height: 1.35,
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Options list
                    ...List.generate(4, (index) {
                      final String label = String.fromCharCode(65 + index); // A, B, C, D
                      final String text = currentQuestion['options'][index];
                      final bool isSelected = _selectedAnswerIndex == index;
                      final int correctIndex = currentQuestion['correctIndex'];

                      return QuizOptionCard(
                        label: label,
                        text: text,
                        isSelected: isSelected,
                        isCorrect: index == correctIndex,
                        isWrong: index != correctIndex,
                        questionAnswered: _questionAnswered,
                        onTap: () => _handleOptionSelect(index),
                      );
                    }),
                    const SizedBox(height: 8),

                    // Elegant Hint block at bottom
                    if (_hintRevealed)
                      HintCard(hintText: currentQuestion['hint']),
                  ],
                ),
              ),
            ),

            // Solid high-fidelity footer area matching screenshot status
            Container(
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(
                color: Colors.white,
                border: Border(
                  top: BorderSide(color: Color(0xFFE8E8E8), width: 1),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Next action countdown status dot
                  Row(
                    children:  [
                      Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: Color(0xFF7F77DD),
                          shape: BoxShape.circle,
                        ),
                      ),
                      SizedBox(width: 8),
                      Text(
                        'Keyingi savol 2 soniyada...',
                        style: TextStyle(
                          color: Color(0xFF949494),
                          fontSize: 12,
                          fontFamily: 'Inter',
                        ),
                      ),
                    ],
                  ),

                  // Next question action button matching visual rounded design
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF7F77DD),
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24),
                      ),
                      elevation: 0,
                    ),
                    onPressed: _nextQuestion,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: const [
                        Text(
                          'Keyingi savol',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(width: 4),
                        Icon(Icons.arrow_forward_rounded, color: Colors.white, size: 14),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
