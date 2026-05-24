import 'package:flutter/material.dart';

class MistakeReviewWidget extends StatefulWidget {
  const MistakeReviewWidget({Key? key}) : super(key: key);

  @override
  State<MistakeReviewWidget> createState() => _MistakeReviewWidgetState();
}

class _MistakeReviewWidgetState extends State<MistakeReviewWidget> {
  bool _isExpanded = true;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xFFE8E8E8)),
        borderRadius: BorderRadius.circular(16),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          // Header Row
          GestureDetector(
            onTap: () {
              setState(() {
                _isExpanded = !_isExpanded;
              });
            },
            child: Container(
              color: const Color(0xFFEEECFD),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  const Text('💡', style: TextStyle(fontSize: 14)),
                  const SizedBox(width: 6),
                  const Text(
                    'Koʻrib chiqish uchun 1 ta xato',
                    style: TextStyle(
                      color: Color(0xFF3C3489),
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Spacer(),
                  Icon(
                    _isExpanded ? Icons.keyboard_arrow_up_rounded : Icons.keyboard_arrow_down_rounded,
                    color: const Color(0xFF3C3489),
                    size: 20,
                  ),
                ],
              ),
            ),
          ),

          // Expandable body matching screenshot item
          if (_isExpanded)
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    '3-savol: 2.5 + 1.75 nechaga teng?',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: const [
                      Text(
                        '✗ Sizning javobingiz: ',
                        style: TextStyle(
                          color: Color(0xFFFA2B36),
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Text(
                        '3.15',
                        style: TextStyle(
                          color: Color(0xFFFA2B36),
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: const [
                      Text(
                        '✓ Toʻgʻri javob: ',
                        style: TextStyle(
                          color: Color(0xFF639922),
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        '4.25',
                        style: TextStyle(
                          color: Color(0xFF639922),
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  GestureDetector(
                    onTap: () {
                      _showMistakeExplanation(context);
                    },
                    child: const Text(
                      'Xatoimni tushuntirib bering',
                      style: TextStyle(
                        color: Color(0xFF7F77DD),
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  void _showMistakeExplanation(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: const [
                Text('🧠', style: TextStyle(fontSize: 20)),
                SizedBox(width: 8),
                Text(
                  'Sizning Xatoingiz Tushuntirishi',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 16),
            const Text(
              'Xato hisoblash usuli:',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
            ),
            const SizedBox(height: 6),
            const Text(
              'Siz 2.5 va 1.75 ni qoshganda butun va kasr qism xonalarining togri joylashuviga etibor bermadingiz. 2.50 va 1.75 qoshilganda poydevor 4.25 chiqadi.',
              style: TextStyle(fontSize: 13, color: Colors.black87, height: 1.5),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF7067CC),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                onPressed: () => Navigator.pop(context),
                child: const Text('Tushunarli (Got it)'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
