import 'package:flutter/material.dart';
import 'models/subject.dart';
import 'screens/home_screen.dart';
import 'screens/leaderboard_screen.dart';
import 'screens/profile_screen.dart';

void main() {
  runApp(const MaktabAiApp());
}

class MaktabAiApp extends StatelessWidget {
  const MaktabAiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Maktab AI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF9FAFB),
        fontFamily: 'Inter',
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF7067CC),
          primary: const Color(0xFF7067CC),
          brightness: Brightness.light,
        ),
      ),
      home: const MainTabContainer(),
    );
  }
}

class MainTabContainer extends StatefulWidget {
  const MainTabContainer({super.key});

  @override
  State<MainTabContainer> createState() => _MainTabContainerState();
}

class _MainTabContainerState extends State<MainTabContainer> {
  int _currentIndex = 0;
  int _level = 4;
  String _studentName = "Elbek";

  late List<Subject> _subjects;

  @override
  void initState() {
    super.initState();
    // Default high-fidelity academic models
    _subjects = [
      Subject(
        id: 'math',
        title: 'Matematika',
        lessons: 12,
        progress: 0.65,
        colorScheme: 'purple',
        iconType: IconType.math,
      ),
      Subject(
        id: 'science',
        title: 'Kimyo/Biologiya',
        lessons: 10,
        progress: 0.40,
        colorScheme: 'green',
        iconType: IconType.science,
        hasRedDot: true,
      ),
      Subject(
        id: 'uzbek',
        title: 'Oʻzbek tili',
        lessons: 8,
        progress: 1.0,
        colorScheme: 'orange',
        iconType: IconType.uzbek,
        hasCheckMark: true,
      ),
      Subject(
        id: 'english',
        title: 'Ingliz tili',
        lessons: 15,
        progress: 0.30,
        colorScheme: 'blue',
        iconType: IconType.english,
      ),
      Subject(
        id: 'english-2',
        title: 'Ingliz tili II',
        lessons: 15,
        progress: 0.30,
        colorScheme: 'blue',
        iconType: IconType.english,
      ),
      Subject(
        id: 'uzbek-2',
        title: 'Oʻzbek tili II',
        lessons: 8,
        progress: 1.0,
        colorScheme: 'orange',
        iconType: IconType.uzbek,
        hasCheckMark: true,
      )
    ];
  }

  void _handleProgressChanged(String id, double newProgress) {
    setState(() {
      _subjects = _subjects.map((sub) {
        if (sub.id == id) {
          return sub.copyWith(
            progress: newProgress,
            hasCheckMark: newProgress >= 1.0,
          );
        }
        return sub;
      }).toList();

      // Fun easter-egg: increment Level if multiple cards are 100% completed
      int doneCount = _subjects.where((s) => s.progress >= 1.0).length;
      _level = 4 + (doneCount > 2 ? doneCount - 2 : 0);
    });
  }

  Widget _getCurrentScreen() {
    switch (_currentIndex) {
      case 1:
        return LeaderboardScreen(
          level: _level,
          studentName: _studentName,
          onBack: () {
            setState(() {
              _currentIndex = 0;
            });
          },
        );
      case 2:
        return ProfileScreen(
          level: _level,
          studentName: _studentName,
          subjectsCount: _subjects.length,
        );
      case 0:
      default:
        return HomeScreen(
          level: _level,
          studentName: _studentName,
          subjects: _subjects,
          onProgressChanged: _handleProgressChanged,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: _getCurrentScreen(),
      ),
      bottomNavigationBar: Container(
        height: 76,
        decoration: BoxDecoration(
          color: const Color(0xFFFCF8FF),
          border: Border(
            top: BorderSide(
              width: 1,
              color: const Color(0x22C8C4D4),
            ),
          ),
          boxShadow: const [
            BoxShadow(
              color: Color(0x08000000),
              blurRadius: 8,
              offset: Offset(0, -3),
            )
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildNavItem(0, Icons.home_rounded, 'Asosiy'),
            _buildNavItem(1, Icons.emoji_events_outlined, 'Reyting'),
            _buildNavItem(2, Icons.person_outline_rounded, 'Profil'),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(int index, IconData icon, String label) {
    final bool isSelected = _currentIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          _currentIndex = index;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF7067CC) : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: isSelected ? Colors.white : const Color(0xFF474552),
              size: 21,
            ),
            const SizedBox(height: 1),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? Colors.white : const Color(0xFF474552),
                fontSize: 10,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
