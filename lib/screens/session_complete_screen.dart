import 'package:flutter/material.dart';
import 'package:hackathon/widgets/progress_comparison_widget.dart';
import 'package:hackathon/widgets/session_action_buttons.dart';
import '../models/subject.dart';
import '../widgets/stars_rating_widget.dart';
import '../widgets/stats_grid_widget.dart';
import '../widgets/mistake_review_widget.dart';

class SessionCompleteScreen extends StatelessWidget {
  final Subject subject;
  final Function(String, double) onProgressChanged;
  final VoidCallback? onRetry;

  const SessionCompleteScreen({
    Key? key,
    required this.subject,
    required this.onProgressChanged,
    this.onRetry,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Top Section: Header & XP Circular Badge
            _buildTopSessionHeader(context),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 10),

                  // Three stars and rating text
                  const StarsRatingWidget(),
                  const SizedBox(height: 24),

                  // Stats overview Grid
                  const StatsGridWidget(),
                  const SizedBox(height: 24),

                  // Collapsible Mistake review section
                  const MistakeReviewWidget(),
                  const SizedBox(height: 24),

                  // Your Progress Comparison banner
                  const ProgressComparisonWidget(),
                  const SizedBox(height: 24),

                  // Lower navigation & action buttons
                  SessionActionButtons(
                    onRetry: () {
                      if (onRetry != null) {
                        onRetry!();
                      }
                      Navigator.pop(context); // goes back to quiz
                    },
                    onBackToLessons: () {
                      // Mark complete & leave back to subject detail
                      onProgressChanged(subject.id, 1.0);
                      Navigator.pop(context); // close complete screen
                      Navigator.pop(context); // close quiz screen
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopSessionHeader(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFE8E4FF), Colors.white],
        ),
      ),
      padding: const EdgeInsets.fromLTRB(20, 56, 20, 16),
      child: Column(
        children: [
          // Close button and screen title
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Dars yakunlandi! ✨',
                style: TextStyle(
                  color: Color(0xFF1C1B21),
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  letterSpacing: -0.5,
                ),
              ),
              GestureDetector(
                onTap: () {
                  onProgressChanged(subject.id, 1.0);
                  Navigator.pop(context);
                  Navigator.pop(context);
                },
                child: Container(
                  width: 32,
                  height: 32,
                  decoration: const BoxDecoration(
                    color: Color(0x197F77DD),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.close_rounded,
                    color: Color(0xFF7F77DD),
                    size: 18,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 28),

          // LEVEL UP Pill
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFFFFD15C), Color(0xFFFF9F0B)],
              ),
              borderRadius: BorderRadius.circular(30),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x33BA7517),
                  blurRadius: 8,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: const Text(
              '🎉 DARAJANGIZ KOʻTARILDI! 4 → 5-BOSQICH',
              style: TextStyle(
                color: Color(0xFF451901),
                fontSize: 10,
                fontWeight: FontWeight.w900,
                letterSpacing: 0.5,
              ),
            ),
          ),
          const SizedBox(height: 18),

          // Grand circular badge representation showing XP Earned
          Container(
            width: 116,
            height: 116,
            padding: const EdgeInsets.all(4),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
                colors: [Color(0xFF7F77DD), Color(0xFF534AB7)],
              ),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Color(0x4C7F77DD),
                  blurRadius: 16,
                  offset: Offset(0, 4),
                )
              ],
            ),
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Text(
                    '+85',
                    style: TextStyle(
                      color: Color(0xFF534AB7),
                      fontSize: 26,
                      fontWeight: FontWeight.w900,
                      height: 1.0,
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    'XP TOʻPLANDI',
                    style: TextStyle(
                      color: Color(0xFF7F77DD),
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
