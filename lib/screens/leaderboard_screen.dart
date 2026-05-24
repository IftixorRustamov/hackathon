import 'package:flutter/material.dart';

class LeaderboardScreen extends StatefulWidget {
  final int level;
  final String studentName;
  final VoidCallback? onBack;

  const LeaderboardScreen({
    Key? key,
    required this.level,
    required this.studentName,
    this.onBack,
  }) : super(key: key);

  @override
  State<LeaderboardScreen> createState() => _LeaderboardScreenState();
}

class _LeaderboardScreenState extends State<LeaderboardScreen> {
  String _selectedTab = 'this_week'; // 'this_week' yoki 'all_time'

  @override
  Widget build(BuildContext context) {
    // Profil bosh harflarini aniqlash
    final String myInitials = widget.studentName.length >= 2
        ? widget.studentName.substring(0, 2).toUpperCase()
        : 'BH';

    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFC),
      body: Column(
        children: [
          // 1. Yuqori qism: Gradient sarlavha va tablar
          _buildHeroHeader(context),

          // 2. O'rta qism: Asosiy yetakchilar ro'yxati (Podium va sinfdoshlar)
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 80), // bottom padding for sticky bar
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Podium (1, 2 va 3-o'rinlar)
                  _buildPodiumSection(),
                  const SizedBox(height: 28),

                  // Divider sarlavha
                  _buildSectionDivider(),
                  const SizedBox(height: 16),

                  // Pastki o'rinlar ro'yxati
                  _buildClassmatesList(),
                ],
              ),
            ),
          ),

          // 3. Quyida: Yopishqoq "SIZ" (YOU) paneli
          _buildStickyYouPanel(myInitials),
        ],
      ),
    );
  }

  // Yuqori darajadagi gradient sarlavha paneli
  Widget _buildHeroHeader(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF7F77DD), Color(0xFF9F9AFF)],
        ),
        borderRadius: BorderRadius.vertical(
          bottom: Radius.circular(28),
        ),
        boxShadow: [
          BoxShadow(
            color: Color(0x3F7F77DD),
            blurRadius: 12,
            offset: Offset(0, 4),
          )
        ],
      ),
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
      child: Column(
        children: [
          // Sarlavha satri
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Ortga qaytish ramziy tugmasi
              GestureDetector(
                onTap: () {
                  if (widget.onBack != null) {
                    widget.onBack!();
                  } else {
                    Navigator.maybePop(context);
                  }
                },
                child: Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.15),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.arrow_back_rounded,
                    color: Colors.white,
                    size: 18,
                  ),
                ),
              ),
              const Text(
                'Yetakchilar safi',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -0.5,
                ),
              ),
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.15),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.info_outline_rounded,
                  color: Colors.white,
                  size: 18,
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),

          // Sinf va ishtirokchilar ma'lumoti
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    '4-A sinfi',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    '18 ta oʻquvchi raqobatlashmoqda',
                    style: TextStyle(
                      color: Color(0xE0FFFFFF),
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
              // Davralar guruhi surati (A, B, C badge)
              Row(
                children: [
                  _buildMiniAvatarBadge('A', const Color(0x33FFFEFE)),
                  Transform.translate(
                    offset: const Offset(-6, 0),
                    child: _buildMiniAvatarBadge('B', const Color(0x33FFFEFE)),
                  ),
                  Transform.translate(
                    offset: const Offset(-12, 0),
                    child: _buildMiniAvatarBadge('C', const Color(0x33FFFEFE)),
                  ),
                  Transform.translate(
                    offset: const Offset(-8, 0),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                      decoration: BoxDecoration(
                        color: const Color(0xFF7F77DD),
                        border: Border.all(color: const Color(0xFF8C86EE), width: 1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Text(
                        '+5',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 9,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Interaktiv Tab o'zgartirgich (Pill)
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.12),
              borderRadius: BorderRadius.circular(30),
            ),
            child: Row(
              children: [
                Expanded(
                  child: _buildHeaderTabButton(
                    label: 'Shu hafta',
                    isActive: _selectedTab == 'this_week',
                    onTap: () {
                      setState(() {
                        _selectedTab = 'this_week';
                      });
                    },
                  ),
                ),
                Expanded(
                  child: _buildHeaderTabButton(
                    label: 'Barcha vaqt',
                    isActive: _selectedTab == 'all_time',
                    onTap: () {
                      setState(() {
                        _selectedTab = 'all_time';
                      });
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Kichik avatar doiracha helper
  Widget _buildMiniAvatarBadge(String text, Color bg) {
    return Container(
      width: 22,
      height: 22,
      decoration: BoxDecoration(
        color: bg,
        shape: BoxShape.circle,
        border: Border.all(color: const Color(0xFF8C86EE), width: 1.5),
      ),
      alignment: Alignment.center,
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 9,
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }

  // Tab tugmasi helper
  Widget _buildHeaderTabButton({
    required String label,
    required bool isActive,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: isActive ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
          boxShadow: isActive
              ? const [
            BoxShadow(
              color: Color(0x19000000),
              blurRadius: 4,
              offset: Offset(0, 2),
            )
          ]
              : null,
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: TextStyle(
            color: isActive ? const Color(0xFF7F77DD) : Colors.white.withOpacity(0.85),
            fontSize: 12,
            fontWeight: isActive ? FontWeight.bold : FontWeight.w500,
          ),
        ),
      ),
    );
  }

  // 1, 2 va 3-o'rinlar podiumi
  Widget _buildPodiumSection() {
    if (_selectedTab == 'this_week') {
      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // 2-o'rin (Malika)
          Expanded(
            child: _buildPodiumCard(
              rankEmoji: '🥈',
              medalColor: const Color(0xFF888780),
              name: 'Malika',
              initials: 'MU',
              level: '5-bosqich',
              xp: '705 XP',
              gradientColors: [const Color(0xFFF1EFE8), Colors.white],
              shadowColor: const Color(0x1A888780),
              avatarBg: const Color(0xFFE1E8F0),
              avatarBorder: const Color(0xFF888780),
              avatarTextCol: const Color(0xFF314157),
              height: 145,
            ),
          ),
          const SizedBox(width: 8),

          // 1-o'rin (Aziz K.) - Eng baland
          Expanded(
            child: _buildPodiumCard(
              rankEmoji: '🏆',
              medalColor: const Color(0xFFFD9900),
              name: 'Aziz K.',
              initials: 'AK',
              level: '6-bosqich',
              xp: '860 XP',
              gradientColors: [const Color(0xFFFAEEDA), Colors.white],
              shadowColor: const Color(0x33BA7517),
              borderWidth: 2,
              borderColor: const Color(0xFFFD9900),
              avatarBg: const Color(0xFFFEF3C6),
              avatarBorder: const Color(0xFFFD9900),
              avatarTextCol: const Color(0xFF963B00),
              height: 175,
              crown: true,
            ),
          ),
          const SizedBox(width: 8),

          // 3-o'rin (Jasur)
          Expanded(
            child: _buildPodiumCard(
              rankEmoji: '🥉',
              medalColor: const Color(0xFFBA4C00),
              name: 'Jasur',
              initials: 'JR',
              level: '5-bosqich',
              xp: '637 XP',
              gradientColors: [const Color(0xFFFAECE7), Colors.white],
              shadowColor: const Color(0x1AD85A30),
              borderColor: const Color(0x44BA4C00),
              avatarBg: const Color(0xFFFFECD4),
              avatarBorder: const Color(0xFFBA4C00),
              avatarTextCol: const Color(0xFF451901),
              height: 135,
            ),
          ),
        ],
      );
    } else {
      // Barcha vaqt uchun boshqa podium holati
      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // 2-o'rin (Aziz K.)
          Expanded(
            child: _buildPodiumCard(
              rankEmoji: '🥈',
              medalColor: const Color(0xFF888780),
              name: 'Aziz K.',
              initials: 'AK',
              level: '6-bosqich',
              xp: '3,860 XP',
              gradientColors: [const Color(0xFFF1EFE8), Colors.white],
              shadowColor: const Color(0x1A888780),
              avatarBg: const Color(0xFFFEF3C6),
              avatarBorder: const Color(0xFF888780),
              avatarTextCol: const Color(0xFF963B00),
              height: 145,
            ),
          ),
          const SizedBox(width: 8),

          // 1-o'rin (Shaxlo K.) - Eng baland
          Expanded(
            child: _buildPodiumCard(
              rankEmoji: '🏆',
              medalColor: const Color(0xFFFD9900),
              name: 'Shaxlo K.',
              initials: 'SK',
              level: '9-bosqich',
              xp: '4,520 XP',
              gradientColors: [const Color(0xFFFAEEDA), Colors.white],
              shadowColor: const Color(0x33BA7517),
              borderWidth: 2,
              borderColor: const Color(0xFFFD9900),
              avatarBg: const Color(0xFFFFD15C),
              avatarBorder: const Color(0xFFFD9900),
              avatarTextCol: const Color(0xFF451901),
              height: 175,
              crown: true,
            ),
          ),
          const SizedBox(width: 8),

          // 3-o'rin (Malika)
          Expanded(
            child: _buildPodiumCard(
              rankEmoji: '🥉',
              medalColor: const Color(0xFFBA4C00),
              name: 'Malika',
              initials: 'MU',
              level: '7-bosqich',
              xp: '3,120 XP',
              gradientColors: [const Color(0xFFFAECE7), Colors.white],
              shadowColor: const Color(0x1AD85A30),
              borderColor: const Color(0x44BA4C00),
              avatarBg: const Color(0xFFE1E8F0),
              avatarBorder: const Color(0xFFBA4C00),
              avatarTextCol: const Color(0xFF314157),
              height: 135,
            ),
          ),
        ],
      );
    }
  }

  // Podium Card tugun strukturasi (premium responsive dizayn)
  Widget _buildPodiumCard({
    required String rankEmoji,
    required Color medalColor,
    required String name,
    required String initials,
    required String level,
    required String xp,
    required List<Color> gradientColors,
    required Color shadowColor,
    double height = 140,
    double borderWidth = 1,
    Color borderColor = const Color(0xFFE8E8E8),
    required Color avatarBg,
    required Color avatarBorder,
    required Color avatarTextCol,
    bool crown = false,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Medal / emoji ustki qismi
        Text(
          rankEmoji,
          style: const TextStyle(fontSize: 22, height: 1.2),
        ),
        const SizedBox(height: 6),

        // Asosiy ustunli karta
        Container(
          height: height,
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
          decoration: ShapeDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: gradientColors,
            ),
            shape: RoundedRectangleBorder(
              side: BorderSide(width: borderWidth, color: borderColor),
              borderRadius: BorderRadius.circular(16),
            ),
            shadows: [
              BoxShadow(
                color: shadowColor,
                blurRadius: 12,
                offset: const Offset(0, 4),
              )
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Avatar
              Container(
                width: crown ? 44 : 38,
                height: crown ? 44 : 38,
                decoration: BoxDecoration(
                  color: avatarBg,
                  shape: BoxShape.circle,
                  border: Border.all(color: avatarBorder, width: 2),
                ),
                alignment: Alignment.center,
                child: Text(
                  initials,
                  style: TextStyle(
                    color: avatarTextCol,
                    fontSize: crown ? 12 : 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 4),

              // Ism
              Text(
                name,
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Color(0xFF1C283C),
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),

              // Level
              Text(
                level,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: medalColor.withOpacity(0.9),
                  fontSize: 9,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const Spacer(),

              // XP
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    xp.split(' ')[0],
                    style: TextStyle(
                      color: medalColor,
                      fontSize: crown ? 16 : 14,
                      fontWeight: FontWeight.w900,
                      height: 1.1,
                    ),
                  ),
                  Text(
                    'XP',
                    style: TextStyle(
                      color: medalColor.withOpacity(0.7),
                      fontSize: 8,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  // Divider va "SINFDOSHLAR" sarlavhasi
  Widget _buildSectionDivider() {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 1,
            color: const Color(0xFFE8E8E8),
          ),
        ),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 12.0),
          child: Text(
            'SINFDOSHLARNING QOLGAN QISMI',
            style: TextStyle(
              color: Color(0xFF949494),
              fontSize: 10,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.5,
            ),
          ),
        ),
        Expanded(
          child: Container(
            height: 1,
            color: const Color(0xFFE8E8E8),
          ),
        ),
      ],
    );
  }

  // Sinfdoshlar ro'yxat ko'rinishi
  Widget _buildClassmatesList() {
    if (_selectedTab == 'this_week') {
      return Card(
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: Color(0xFFE8E8E8)),
        ),
        elevation: 0,
        child: Column(
          children: [
            _buildClassmateItem(
              rank: '4',
              name: 'Nilufar Ortiqova',
              initials: 'NO',
              badges: '4-bosqich • Aqlli',
              xp: '498',
              avatarBg: const Color(0xFF00BBA6),
              avatarBorder: const Color(0xFF009689),
              progress: 0.60,
            ),
            const Divider(height: 1, color: Color(0xFFE8E8E8)),
            _buildClassmateItem(
              rank: '5',
              name: 'Sardor Toshmatov',
              initials: 'ST',
              badges: '3-bosqich • Bilimdon',
              xp: '298',
              avatarBg: const Color(0xFF7F77DD),
              avatarBorder: const Color(0xFF534AB7),
              progress: 0.45,
            ),
            const Divider(height: 1, color: Color(0xFFE8E8E8)),
            _buildClassmateItem(
              rank: '6',
              name: 'Dilnoza Karimova',
              initials: 'DK',
              badges: '3-bosqich • Bilimdon',
              xp: '275',
              avatarBg: const Color(0xFFFF6800),
              avatarBorder: const Color(0xFFF44900),
              progress: 0.38,
            ),
            const Divider(height: 1, color: Color(0xFFE8E8E8)),
            _buildClassmateItem(
              rank: '7',
              name: 'Rustam Aliyev',
              initials: 'RA',
              badges: '3-bosqich • Bilimdon',
              xp: '240',
              avatarBg: const Color(0xFF2B7FFF),
              avatarBorder: const Color(0xFF155CFB),
              progress: 0.25,
            ),
            const Divider(height: 1, color: Color(0xFFE8E8E8)),
            _buildClassmateItem(
              rank: '8',
              name: 'Gulnora Nematova',
              initials: 'GN',
              badges: '2-bosqich • Havaskor',
              xp: '195',
              avatarBg: const Color(0xFFF6329A),
              avatarBorder: const Color(0xFFE50076),
              progress: 0.15,
            ),
            const Divider(height: 1, color: Color(0xFFE8E8E8)),
            _buildClassmateItem(
              rank: '18',
              name: 'Zebo Yuldasheva',
              initials: 'ZY',
              badges: '1-bosqich • Boshlovchi',
              xp: '15',
              avatarBg: const Color(0xFF90A1B8),
              avatarBorder: const Color(0xFF61738D),
              progress: 0.03,
              inactive: true,
            ),
          ],
        ),
      );
    } else {
      // Barcha vaqt uchun boshqacha ro'yxat ma'lumoti
      return Card(
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: Color(0xFFE8E8E8)),
        ),
        elevation: 0,
        child: Column(
          children: [
            _buildClassmateItem(
              rank: '4',
              name: 'Jasur Rustamov',
              initials: 'JR',
              badges: '5-bosqich • Aqlli',
              xp: '2,840',
              avatarBg: const Color(0xFFFFB900),
              avatarBorder: const Color(0xFFD38B00),
              progress: 0.70,
            ),
            const Divider(height: 1, color: Color(0xFFE8E8E8)),
            _buildClassmateItem(
              rank: '5',
              name: 'Sardor Toshmatov',
              initials: 'ST',
              badges: '3-bosqich • Bilimdon',
              xp: '1,980',
              avatarBg: const Color(0xFF7F77DD),
              avatarBorder: const Color(0xFF534AB7),
              progress: 0.55,
            ),
            const Divider(height: 1, color: Color(0xFFE8E8E8)),
            _buildClassmateItem(
              rank: '7',
              name: 'Nilufar Ortiqova',
              initials: 'NO',
              badges: '4-bosqich • Aqlli',
              xp: '1,498',
              avatarBg: const Color(0xFF00BBA6),
              avatarBorder: const Color(0xFF009689),
              progress: 0.40,
            ),
            const Divider(height: 1, color: Color(0xFFE8E8E8)),
            _buildClassmateItem(
              rank: '8',
              name: 'Dilnoza Karimova',
              initials: 'DK',
              badges: '3-bosqich • Bilimdon',
              xp: '1,275',
              avatarBg: const Color(0xFFFF6800),
              avatarBorder: const Color(0xFFF44900),
              progress: 0.30,
            ),
          ],
        ),
      );
    }
  }

  // Talaba ro'yxat qatori (Figma elementining yuqori aniqlikdagi namunasi)
  Widget _buildClassmateItem({
    required String rank,
    required String name,
    required String initials,
    required String badges,
    required String xp,
    required Color avatarBg,
    required Color avatarBorder,
    required double progress,
    bool inactive = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      child: Opacity(
        opacity: inactive ? 0.6 : 1.0,
        child: Row(
          children: [
            // Rangi/Tartibi
            SizedBox(
              width: 24,
              child: Text(
                rank,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Color(0xFF949494),
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(width: 8),

            // Profil rasmi/boshi harflari
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: avatarBg,
                shape: BoxShape.circle,
                border: Border.all(color: avatarBorder, width: 1.5),
              ),
              alignment: Alignment.center,
              child: Text(
                initials,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(width: 10),

            // Profil tafsilotlari
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Colors.black,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      if (inactive)
                        Container(
                          margin: const EdgeInsets.only(left: 6),
                          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                          decoration: BoxDecoration(
                            color: const Color(0xFFE1E8F0),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: const Text(
                            'faol emas',
                            style: TextStyle(
                              color: Color(0xFF314157),
                              fontSize: 8,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    badges,
                    style: const TextStyle(
                      color: Color(0xFF949494),
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ),

            // Progress bar va ballar birlashmasi
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Kichik vizual mikroskala (Progress Tracker bar)
                Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE8E8E8),
                    borderRadius: BorderRadius.circular(2),
                  ),
                  child: FractionallySizedBox(
                    alignment: Alignment.centerLeft,
                    widthFactor: progress,
                    child: Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFF7F77DD),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),

                // Ball ko'rsatuvchi
                Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Text(
                      xp,
                      style: const TextStyle(
                        color: Color(0xFF7F77DD),
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(width: 1.5),
                    const Text(
                      'XP',
                      style: TextStyle(
                        color: Color(0xFF949494),
                        fontSize: 8,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 4),
                const Icon(
                  Icons.chevron_right_rounded,
                  color: Color(0xFFE1E1E1),
                  size: 16,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Yopishqoq pastki panel: "SIZ" (YOU) bo'limi
  Widget _buildStickyYouPanel(String myInitials) {
    // Joriy foydalanuvchining reyting tartibi
    final String myRank = _selectedTab == 'this_week' ? '12' : '6';
    final String myXp = _selectedTab == 'this_week' ? '124' : '1,810';

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        border: const Border(
          top: BorderSide(width: 1, color: Color(0xFFE8E8E8)),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 10,
            offset: const Offset(0, -4),
          )
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              // Yuqoriga siljish belgisi va foydalanuvchi reytingi
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    '▲',
                    style: TextStyle(
                      color: Color(0xFF7F77DD),
                      fontSize: 8,
                      height: 1.0,
                    ),
                  ),
                  Text(
                    myRank,
                    style: const TextStyle(
                      color: Color(0xFF7F77DD),
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 12),

              // Joylashuv profil surati
              Container(
                width: 38,
                height: 38,
                padding: const EdgeInsets.all(2),
                decoration: BoxDecoration(
                  color: const Color(0xFFEEEDFE),
                  shape: BoxShape.circle,
                  border: Border.all(color: const Color(0xFF7F77DD), width: 1.5),
                ),
                alignment: Alignment.center,
                child: Text(
                  myInitials,
                  style: const TextStyle(
                    color: Color(0xFF3C3489),
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 10),

              // Foydalanuvchi ma'lumotlari
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      Text(
                        widget.studentName,
                        style: const TextStyle(
                          color: Color(0xFF3C3489),
                          fontSize: 12,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1.5),
                        decoration: BoxDecoration(
                          color: const Color(0xFF7F77DD),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Text(
                          'SIZ',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 8,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${widget.level}-bosqich • Bilimdon',
                    style: const TextStyle(
                      color: Color(0xFF949494),
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ],
          ),

          // SIZ to'plagan ball (XP) ko'rsatkichi
          Row(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Text(
                    myXp,
                    style: const TextStyle(
                      color: Color(0xFF7F77DD),
                      fontSize: 14,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(width: 2),
                  const Text(
                    'XP',
                    style: TextStyle(
                      color: Color(0xFF949494),
                      fontSize: 9,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 6),
              const Icon(
                Icons.chevron_right_rounded,
                color: Color(0xFF7F77DD),
                size: 18,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
