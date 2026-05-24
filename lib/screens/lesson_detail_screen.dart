import 'package:flutter/material.dart';
import '../models/subject.dart';
import 'quiz_screen.dart';

class LessonDetailScreen extends StatefulWidget {
  final Subject subject;
  final String lessonTitle;
  final Function(String, double) onProgressChanged;

  const LessonDetailScreen({
    Key? key,
    required this.subject,
    required this.lessonTitle,
    required this.onProgressChanged,
  }) : super(key: key);

  @override
  State<LessonDetailScreen> createState() => _LessonDetailScreenState();
}

class _LessonDetailScreenState extends State<LessonDetailScreen> {
  bool _isPlaying = true;
  double _playbackSpeed = 1.25;
  double _audioPosition = 195.0; // 3:15 in seconds
  final double _audioDuration = 500.0; // 8:20 in seconds
  bool _quickCheckAnswered = true;
  bool _quizActive = false;
  int _currentQuizQuestion = 0;
  int? _selectedAnswerIndex;
  bool _quizFinished = false;
  int _quizScore = 0;

  final List<Map<String, dynamic>> _quizQuestions = [
    {
      'question': 'Oʻsimlik hujayralarida fotosintez jarayoni qaysi organoidda amalga oshadi?',
      'options': [
        'Mitoxondriya',
        'Xloroplast',
        'Ribosoma',
        'Hujayra qobigʻi'
      ],
      'correctIndex': 1,
    },
    {
      'question': 'Xloroplastlar ichida quyosh energiyasini qaysi kimyoviy birikma yutadi?',
      'options': [
        'Xlorofill',
        'Karotinoid',
        'Antosian',
        'Gemoglobin'
      ],
      'correctIndex': 0,
    },
    {
      'question': 'Fotosintez natijasida qanday asosiy mahsulotlar hosil boʻladi?',
      'options': [
        'Karbonat angidrid va shakar',
        'Suv va uglerod',
        'Glyukoza va kislorod',
        'Azot va issiqlik'
      ],
      'correctIndex': 2,
    }
  ];

  String _formatDuration(double seconds) {
    final int minutes = (seconds / 60).floor();
    final int remainingSeconds = (seconds % 60).floor();
    return '$minutes:${remainingSeconds.toString().padLeft(2, '0')}';
  }

  void _cycleSpeed() {
    setState(() {
      if (_playbackSpeed == 1.0) {
        _playbackSpeed = 1.25;
      } else if (_playbackSpeed == 1.25) {
        _playbackSpeed = 1.5;
      } else if (_playbackSpeed == 1.5) {
        _playbackSpeed = 2.0;
      } else {
        _playbackSpeed = 1.0;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // Scrollable content area
          SafeArea(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.only(top: 220, bottom: 40),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Main Body Content
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 20.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Category Title Tags
                        Row(
                          children: [
                            const Text(
                              '🌿',
                              style: TextStyle(
                                fontSize: 12,
                              ),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              '${widget.subject.title.toUpperCase()} • OʻSIMLIK TIZIMLARI',
                              style: const TextStyle(
                                color: Color(0xFF0369A1),
                                fontSize: 12,
                                fontFamily: 'Inter',
                                fontWeight: FontWeight.bold,
                                letterSpacing: 0.6,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),

                        // Title Article
                        Text(
                          widget.lessonTitle,
                          style: const TextStyle(
                            color: Colors.black,
                            fontSize: 22,
                            fontFamily: 'Inter',
                            fontWeight: FontWeight.w700,
                            height: 1.3,
                          ),
                        ),
                        const SizedBox(height: 12),

                        // Audio features row
                        Row(
                          children: [
                            const Icon(Icons.timer_outlined, size: 14, color: Color(0xFF949494)),
                            const SizedBox(width: 4),
                            const Text(
                              '12 daqiqalik oʻqish',
                              style: TextStyle(
                                color: Color(0xFF949494),
                                fontSize: 12,
                                fontFamily: 'Inter',
                              ),
                            ),
                            const SizedBox(width: 12),
                            const Icon(Icons.align_vertical_bottom_rounded, size: 14, color: Color(0xFF949494)),
                            const SizedBox(width: 4),
                            const Text(
                              '8 daqiqalik audio dars',
                              style: TextStyle(
                                color: Color(0xFF949494),
                                fontSize: 12,
                                fontFamily: 'Inter',
                              ),
                            ),
                            const SizedBox(width: 12),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                              decoration: BoxDecoration(
                                color: const Color(0xFFE0F2FE),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: const Text(
                                '4-bosqich',
                                style: TextStyle(
                                  color: Color(0xFF0369A1),
                                  fontSize: 10,
                                  fontFamily: 'Inter',
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 24),

                        // Chapter 1: Role of Sunlight
                        _buildChapterCard(
                          chapterNumber: 1,
                          title: 'Quyosh nurining roli',
                          bodyText: 'Oʻsimliklar quyosh nuridan asosiy energiya manbai sifatida foydalanadi. Fotosintez orqali quyosh energiyasi kimyoviy energiyaga aylanadi.',
                          highlightedWord: 'quyosh',
                          iconColor: const Color(0xFF639922),
                        ),
                        const SizedBox(height: 24),

                        // Chapter 2: Chlorophyll & Leaves
                        _buildChapterCard(
                          chapterNumber: 2,
                          title: 'Xlorofill va barglar',
                          bodyText: 'Oʻsimlik hujayralari ichida xloroplastlar deb ataladigan maxsus tuzilmalar mavjud. Ularda quyosh nurini yutadigan va oʻsimliklarga yorqin yashil rang beradigan xlorofill pigmenti mavjud.',
                          highlightedWord: 'xloroplastlar',
                          highlightedWord2: 'xlorofill',
                          iconColor: const Color(0xFF0EA5E9),
                          customChild: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 12),
                              // Interactive chloroplast structure image mock
                              Column(
                                children: [
                                  Container(
                                    width: double.infinity,
                                    decoration: BoxDecoration(
                                      color: const Color(0x33E8E7E7),
                                      border: Border.all(color: const Color(0xFFE8E8E8)),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    clipBehavior: Clip.antiAlias,
                                    child: Image.network(
                                      'https://placehold.co/400x230/e8f5e9/2e7d32?text=Chloroplast+Structure',
                                      fit: BoxFit.cover,
                                      height: 180,
                                    ),
                                  ),
                                  Container(
                                    width: double.infinity,
                                    padding: const EdgeInsets.symmetric(vertical: 8),
                                    alignment: Alignment.center,
                                    child: const Text(
                                      'Xloroplast tuzilishi va yorugʻlikning yutilishi',
                                      style: TextStyle(
                                        color: Color(0xFF949494),
                                        fontSize: 12,
                                        fontStyle: FontStyle.italic,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),

                              // Quick check blue panel
                              Container(
                                width: double.infinity,
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: const Color(0x33E0F1FD),
                                  border: const Border(
                                    left: BorderSide(color: Color(0xFF0EA5E9), width: 4),
                                  ),
                                  borderRadius: const BorderRadius.only(
                                    topRight: Radius.circular(8),
                                    bottomRight: Radius.circular(8),
                                  ),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: const [
                                        Text('💡', style: TextStyle(fontSize: 14)),
                                        SizedBox(width: 8),
                                        Text(
                                          'Tezkor savol-javob',
                                          style: TextStyle(
                                            color: Color(0xFF0369A1),
                                            fontSize: 12,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 8),
                                    const Text(
                                      'Oʻsimliklar ichida qaysi pigment quyosh energiyasini ushlab qoladi?',
                                      style: TextStyle(
                                        color: Colors.black87,
                                        fontSize: 13,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    if (_quickCheckAnswered) ...[
                                      const SizedBox(height: 12),
                                      Row(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: const [
                                          Icon(Icons.check_circle_outline, color: Color(0xFF639922), size: 16),
                                          SizedBox(width: 6),
                                          Expanded(
                                            child: Text(
                                              'Xlorofill, u barglarga yashil rang ham beradi.',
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
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 24),

                        // Chapter 3: Glucose and Oxygen
                        _buildChapterCard(
                          chapterNumber: 3,
                          title: 'Glyukoza va kislorod',
                          bodyText: 'Yorugʻlik energiyasidan foydalanib, oʻsimliklar suv va karbonat angidridni oziq-ovqat uchun glyukozaga aylantiradi va hayotiy muhim mahsulot sifatida kislorod ajratib chiqaradi.',
                          iconColor: const Color(0xFFE8E8E8),
                        ),
                        const SizedBox(height: 32),

                        // Interactive Quiz widget block
                        _buildInteractiveQuizSection(),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Custom beautiful floating player widget (stays at top)
          Positioned(
            left: 0,
            right: 0,
            top: 0,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: SafeArea(
                bottom: false,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Navigation top bar
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.black87, size: 20),
                            onPressed: () => Navigator.pop(context),
                          ),
                          Text(
                            widget.lessonTitle,
                            style: const TextStyle(
                              color: Colors.black,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.more_horiz_rounded, color: Colors.black87),
                            onPressed: () {},
                          ),
                        ],
                      ),
                    ),

                    // Player Area
                    Container(
                      width: double.infinity,
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [Color(0xFF0EA5E9), Colors.white],
                        ),
                      ),
                      padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.08),
                              blurRadius: 8,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        padding: const EdgeInsets.all(16),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            // Play/Pause circular button
                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  _isPlaying = !_isPlaying;
                                });
                              },
                              child: Container(
                                width: 56,
                                height: 56,
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Color(0xFF0EA5E9),
                                ),
                                child: Icon(
                                  _isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
                                  color: Colors.white,
                                  size: 32,
                                ),
                              ),
                            ),
                            const SizedBox(width: 14),

                            // Wave / Slider block
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Text(
                                    'AUDIO DARS',
                                    style: TextStyle(
                                      color: Color(0xFF949494),
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                      letterSpacing: 0.6,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  const Text(
                                    '2-qism: Xlorofill va barglar',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  const SizedBox(height: 4),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        '${_formatDuration(_audioPosition)} / ${_formatDuration(_audioDuration)}',
                                        style: const TextStyle(
                                          color: Color(0xFF949494),
                                          fontSize: 12,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 4),
                                  // Simplified elegant custom progress bar
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(2),
                                    child: LinearProgressIndicator(
                                      value: _audioPosition / _audioDuration,
                                      backgroundColor: const Color(0xFFE8E8E8),
                                      valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF0EA5E9)),
                                      minHeight: 4,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 10),

                            // Speed control pill
                            GestureDetector(
                              onTap: _cycleSpeed,
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFE0F2FE),
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(
                                    color: const Color(0x330EA4E8),
                                    width: 1,
                                  ),
                                ),
                                child: Text(
                                  '${_playbackSpeed}x',
                                  style: const TextStyle(
                                    color: Color(0xFF0369A1),
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    // Custom Audio Sound Wave Bar graphics
                    Container(
                      height: 16,
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(horizontal: 36),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(35, (index) {
                          // Dynamic fake wave lines
                          final double waveHeight = (index % 5) * 2 + (index % 3) * 3 + 4.0;
                          final bool isPlayed = index < 15;
                          return Container(
                            margin: const EdgeInsets.symmetric(horizontal: 1.5),
                            width: 2,
                            height: waveHeight,
                            decoration: BoxDecoration(
                              color: isPlayed ? const Color(0xFF0EA5E9) : const Color(0xFFE8E8E8),
                              borderRadius: BorderRadius.circular(1),
                            ),
                          );
                        }),
                      ),
                    ),
                    const SizedBox(height: 8),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChapterCard({
    required int chapterNumber,
    required String title,
    required String bodyText,
    String? highlightedWord,
    String? highlightedWord2,
    required Color iconColor,
    Widget? customChild,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(top: 4, left: 12, bottom: 4),
      decoration: BoxDecoration(
        border: Border(
          left: BorderSide(
            width: 4,
            color: iconColor,
          ),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    width: 24,
                    height: 24,
                    decoration: const BoxDecoration(
                      color: Color(0xFF0EA5E9),
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      '$chapterNumber',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              IconButton(
                icon: const Icon(Icons.volume_up, color: Color(0xFF0EA5E9), size: 18),
                onPressed: () {},
              ),
            ],
          ),
          const SizedBox(height: 8),

          // Render paragraph with highlighted words if exists
          RichText(
            text: TextSpan(
              style: const TextStyle(
                color: Colors.black87,
                fontSize: 14,
                fontFamily: 'Inter',
                height: 1.6,
              ),
              children: _buildRichTextSpans(bodyText, highlightedWord, highlightedWord2),
            ),
          ),

          if (customChild != null) customChild,
        ],
      ),
    );
  }

  List<InlineSpan> _buildRichTextSpans(String text, String? hw, String? hw2) {
    if (hw == null) return [TextSpan(text: text)];

    final List<InlineSpan> spans = [];
    int startIdx = 0;

    // Search and highlight hw
    if (text.contains(hw)) {
      final int index = text.indexOf(hw);
      spans.add(TextSpan(text: text.substring(0, index)));

      // Add highlighted box widget span!
      spans.add(
        WidgetSpan(
          alignment: PlaceholderAlignment.middle,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
            decoration: BoxDecoration(
              color: const Color(0xFFE0F2FE),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              hw,
              style: const TextStyle(
                color: Color(0xFF0369A1),
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      );

      startIdx = index + hw.length;
    }

    String remainder = text.substring(startIdx);
    if (hw2 != null && remainder.contains(hw2)) {
      final int index2 = remainder.indexOf(hw2);
      spans.add(TextSpan(text: remainder.substring(0, index2)));

      spans.add(
        WidgetSpan(
          alignment: PlaceholderAlignment.middle,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
            decoration: BoxDecoration(
              color: const Color(0xFFE0F2FE),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              hw2,
              style: const TextStyle(
                color: Color(0xFF0369A1),
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      );
      spans.add(TextSpan(text: remainder.substring(index2 + hw2.length)));
    } else {
      spans.add(TextSpan(text: remainder));
    }

    return spans;
  }

  Widget _buildInteractiveQuizSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: const Alignment(0.3, -0.3),
          end: const Alignment(0.7, 1.3),
          colors: [
            const Color(0xFFE0F2FE).withValues(alpha: 0.8),
            const Color(0xFF0EA5E8).withValues(alpha: 0.1),
          ],
        ),
        border: Border.all(color: const Color(0x330EA4E8)),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _quizActive ? _buildActiveQuizWidget() : _buildQuizInviteWidget(),
        ],
      ),
    );
  }

  Widget _buildQuizInviteWidget() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('⚡', style: TextStyle(fontSize: 20)),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'Interaktiv test darsi mavjud',
                    style: TextStyle(
                      color: Color(0xFF0369A1),
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Savollar orqali oʻrganishni afzal koʻrasizmi? Bilimingizni sinab koʻrish uchun interaktiv rejimga oʻting!',
                    style: TextStyle(
                      color: Colors.black87,
                      fontSize: 12,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => QuizScreen(
                  subject: widget.subject,
                  onProgressChanged: widget.onProgressChanged,
                ),
              ),
            );
          },
          child: Container(
            width: double.infinity,
            height: 40,
            decoration: BoxDecoration(
              color: const Color(0xFF0EA5E9),
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.1),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Text('🎮', style: TextStyle(color: Colors.white)),
                SizedBox(width: 8),
                Text(
                  'Interaktiv testni boshlash',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildActiveQuizWidget() {
    if (_quizFinished) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Align(
            alignment: Alignment.center,
            child: Text(
              '🎉 Test muvaffaqiyatli yakunlandi!',
              style: TextStyle(
                color: Color(0xFF0369A1),
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Sizning natijangiz: $_quizScore / ${_quizQuestions.length}',
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Ajoyib! Siz berilgan barcha savollarga muvaffaqiyatli javob berib, darsni mukammal oʻrgandingiz.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12,
              color: Colors.black54,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () {
                    setState(() {
                      _quizActive = false;
                    });
                  },
                  child: const Text('Darsga qaytish'),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF0EA5E9),
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () {
                    // Feed 0.15 additional progress to core subject
                    widget.onProgressChanged(widget.subject.id, 1.0);
                    setState(() {
                      _quizActive = false;
                    });
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Fan toʻliq yakunlandi! 100% oʻzlashtirish qayd etildi.'),
                        backgroundColor: Colors.green,
                      ),
                    );
                  },
                  child: const Text('Darsni yakunlash'),
                ),
              ),
            ],
          )
        ],
      );
    }

    final currentItem = _quizQuestions[_currentQuizQuestion];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '${_currentQuizQuestion + 1}-savol, jami ${_quizQuestions.length}',
              style: const TextStyle(
                color: Color(0xFF0369A1),
                fontSize: 11,
                fontWeight: FontWeight.bold,
              ),
            ),
            GestureDetector(
              onTap: () {
                setState(() {
                  _quizActive = false;
                });
              },
              child: const Icon(Icons.close_rounded, size: 16, color: Colors.grey),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Text(
          currentItem['question'],
          style: const TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 13,
          ),
        ),
        const SizedBox(height: 12),
        ...List.generate(4, (index) {
          final String option = currentItem['options'][index];
          final bool isSelected = _selectedAnswerIndex == index;
          Color optionBg = Colors.white;
          Color optionText = Colors.black87;
          BorderSide border = BorderSide(color: Colors.grey.shade200);

          if (_selectedAnswerIndex != null) {
            final int correctIdx = currentItem['correctIndex'];
            if (index == correctIdx) {
              optionBg = const Color(0xFFECFDF5);
              optionText = const Color(0xFF059669);
              border = const BorderSide(color: Color(0xFF10B981), width: 1.5);
            } else if (isSelected) {
              optionBg = const Color(0xFFFEF2F2);
              optionText = const Color(0xFFDC2626);
              border = const BorderSide(color: Color(0xFFEF4444), width: 1.5);
            }
          } else if (isSelected) {
            border = const BorderSide(color: Color(0xFF0EA5E9), width: 1.5);
          }

          return GestureDetector(
            onTap: _selectedAnswerIndex == null
                ? () {
              setState(() {
                _selectedAnswerIndex = index;
              });
            }
                : null,
            child: Container(
              width: double.infinity,
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: optionBg,
                borderRadius: BorderRadius.circular(10),
                border: Border.fromBorderSide(border),
              ),
              child: Text(
                option,
                style: TextStyle(
                  color: optionText,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          );
        }),
        if (_selectedAnswerIndex != null) ...[
          const SizedBox(height: 12),
          Align(
            alignment: Alignment.centerRight,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF0EA5E9),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              ),
              onPressed: () {
                setState(() {
                  if (_selectedAnswerIndex == currentItem['correctIndex']) {
                    _quizScore++;
                  }
                  if (_currentQuizQuestion + 1 < _quizQuestions.length) {
                    _currentQuizQuestion++;
                    _selectedAnswerIndex = null;
                  } else {
                    _quizFinished = true;
                  }
                });
              },
              child: Text(
                _currentQuizQuestion + 1 < _quizQuestions.length ? 'Keyingisi' : 'Tugatish',
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
              ),
            ),
          )
        ],
      ],
    );
  }
}
