import 'package:flutter/material.dart';

class ProfileScreen extends StatefulWidget {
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
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _notificationEnabled = true;
  bool _darkModeEnabled = false;

  @override
  Widget build(BuildContext context) {
    // Profil bosh harflari
    final String initials = widget.studentName.length >= 2
        ? widget.studentName.substring(0, 2).toUpperCase()
        : 'AK';

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FB),
      body: Stack(
        children: [
          // 1. Yuqori fon sarlavha gradienti
          _buildGradientBackground(),

          // 2. Asosiy mazmuni
          Positioned.fill(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 56, 16, 32),
              child: Column(
                children: [
                  // Sarlavha satri
                  _buildTopTitleRow(),
                  const SizedBox(height: 24),

                  // Oʻquvchining profili va daraja maʼlumotlari kartasi
                  _buildProfileCard(initials),
                  const SizedBox(height: 20),

                  // Faollik streak heatmap-diogrammasi
                  _buildActivityChart(),
                  const SizedBox(height: 20),

                  // Oʻquv statistikasi griddagi koʻrinishi
                  _buildStatsGrid(),
                  const SizedBox(height: 20),

                  // Yutuqlar karuseli
                  _buildAchievementsSection(),
                  const SizedBox(height: 20),

                  // Sozlamalar paneli va boshqaruv elementi
                  _buildSettingsPanel(),
                  const SizedBox(height: 24),

                  // Maktab AI versiyasi va mualliflik huquqi
                  _buildFooterVersion(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Yuqori fon gradienti bezak qismi
  Widget _buildGradientBackground() {
    return Positioned(
      left: 0,
      right: 0,
      top: 0,
      child: Container(
        height: 220,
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
      ),
    );
  }

  // Yuqori "Profile" deb yozilgan sarlavha
  Widget _buildTopTitleRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const SizedBox(width: 32), // Chap tomondan muvozanat uchun
        const Text(
          'Profil paneli',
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
            Icons.more_horiz_rounded,
            color: Colors.white,
            size: 18,
          ),
        ),
      ],
    );
  }

  // Foydalanuvchining asosiy kartasi (Ovoz, rasm, darajalar va XP tizimi)
  Widget _buildProfileCard(String initials) {
    const int currentXp = 860;
    const int targetXp = 1300;
    final int progressPercentage = ((currentXp / targetXp) * 100).toInt();
    final int xpLeft = targetXp - currentXp;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFE8E8E8)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x197F77DD),
            blurRadius: 24,
            offset: Offset(0, 8),
          )
        ],
      ),
      child: Column(
        children: [
          // Avatar (Bosh harflar bilan bezatilgan va kamera o'tish tugmasi)
          Stack(
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: const BoxDecoration(
                  color: Color(0xFF7F77DD),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Color(0x337F77DD),
                      blurRadius: 12,
                      offset: Offset(0, 4),
                    )
                  ],
                ),
                alignment: Alignment.center,
                child: Text(
                  initials,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  width: 26,
                  height: 26,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    border: Border.all(color: const Color(0xFFE8E8E8), width: 1),
                  ),
                  alignment: Alignment.center,
                  child: const Icon(
                    Icons.camera_alt_outlined,
                    color: Color(0xFF7E7E7E),
                    size: 14,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Ism va sinfi
          Text(
            widget.studentName,
            style: const TextStyle(
              color: Colors.black,
              fontSize: 18,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            '4-A sinfi — Matematika darsi',
            style: TextStyle(
              color: Color(0xFF949494),
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 16),

          // Darajali pill nishoni
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: const Color(0xFFEEEDFE),
              borderRadius: BorderRadius.circular(30),
              border: Border.all(color: const Color(0x337F76DC)),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '${widget.level}-BOSQICH',
                  style: const TextStyle(
                    color: Color(0xFF3C3489),
                    fontSize: 12,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(height: 2),
                const Text(
                  'Bilim izlanuvchisi',
                  style: TextStyle(
                    color: Color(0xFF7F77DD),
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // XP Koʻrsatkich progress-bari
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text(
                    '860 XP',
                    style: TextStyle(
                      color: Color(0xFF7F77DD),
                      fontSize: 12,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  Text(
                    '1,300 XP',
                    style: TextStyle(
                      color: Color(0xFF949494),
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              // Chiroyli chiziqli progress
              Container(
                width: double.infinity,
                height: 8,
                decoration: BoxDecoration(
                  color: const Color(0xFFE8E8E8),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: FractionallySizedBox(
                  alignment: Alignment.centerLeft,
                  widthFactor: 860 / 1300,
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF7F77DD), Color(0xFF534AB7)],
                      ),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              // Qolgan ball haqida eslatma
              Center(
                child: Text(
                  'Keyingi darajagacha yana $xpLeft XP kerak',
                  style: const TextStyle(
                    color: Color(0xFF949494),
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // GitHub uslubidagi interaktiv faollik streak diagrammasi
  Widget _buildActivityChart() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFE8E8E8)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                'Faollik bayonnomasi',
                style: TextStyle(
                  color: Color(0xFF111827),
                  fontSize: 14,
                  fontWeight: FontWeight.w900,
                ),
              ),
              Text(
                '14 kunlik seriya 🔥',
                style: TextStyle(
                  color: Color(0xFFFA6800),
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),

          // Heatmap grid (15 ustun, 7 satr)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(15, (colIndex) {
              return Column(
                children: List.generate(7, (rowIndex) {
                  // Turli rang dastalari
                  final int factor = (colIndex * 3 + rowIndex * 2) % 6;
                  Color cellColor;
                  if (factor == 0 || factor == 1) {
                    cellColor = const Color(0xFFF3F4F6); // Bo'm-bo'sh
                  } else if (factor == 2) {
                    cellColor = const Color(0xFFEEEDFE); // Kamroq faol
                  } else if (factor == 3) {
                    cellColor = const Color(0xFFAFA9EC); // Muted faol
                  } else {
                    cellColor = const Color(0xFF7F77DD); // Juda faol
                  }
                  return Container(
                    width: 7,
                    height: 7,
                    margin: const EdgeInsets.only(bottom: 3),
                    decoration: BoxDecoration(
                      color: cellColor,
                      borderRadius: BorderRadius.circular(1.5),
                    ),
                  );
                }),
              );
            }),
          ),
          const SizedBox(height: 8),

          // Diagramma ostidagi tavsif va belgilar izohi
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Seriyani saqlash uchun bugun ham dars qiling!',
                style: TextStyle(
                  color: Color(0xFF949494),
                  fontSize: 9,
                ),
              ),
              Row(
                children: [
                  const Text('Kam ', style: TextStyle(color: Color(0xFF949494), fontSize: 9)),
                  _buildLegendDot(const Color(0xFFF3F4F6)),
                  _buildLegendDot(const Color(0xFFEEEDFE)),
                  _buildLegendDot(const Color(0xFFAFA9EC)),
                  _buildLegendDot(const Color(0xFF7F77DD)),
                  const Text(' Koʻp', style: TextStyle(color: Color(0xFF949494), fontSize: 9)),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Diagrammadagi kichik rang belgisi
  Widget _buildLegendDot(Color color) {
    return Container(
      width: 6,
      height: 6,
      margin: const EdgeInsets.symmetric(horizontal: 1.5),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(1.5),
      ),
    );
  }

  // Oʻquv statistikasi griddagi koʻrinishi
  Widget _buildStatsGrid() {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: 1.6,
      children: [
        _buildStatTile('🎯', '87%', 'Oʻrtacha aniqlik', const Color(0xFF639922)),
        _buildStatTile('📚', '${widget.subjectsCount}', 'Faol fanlar soni', const Color(0xFF7F77DD)),
        _buildStatTile('🔥', '7 kun', 'Eng yaxshi seriya', const Color(0xFFF44900)),
        _buildStatTile('📅', '28 kun', 'Dars kunlari', Colors.black87),
      ],
    );
  }

  // Chiroyli olingan stat-porpustka helperi
  Widget _buildStatTile(String emoji, String val, String subtitle, Color color) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE8E8E8)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(emoji, style: const TextStyle(fontSize: 18)),
          const SizedBox(height: 4),
          Text(
            val,
            style: TextStyle(
              color: color,
              fontSize: 18,
              fontWeight: FontWeight.w900,
              height: 1.1,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Color(0xFF949494),
              fontSize: 10,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  // Yutuqlarning gorizontal karuseli
  Widget _buildAchievementsSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFE8E8E8)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                'Mening yutuqlarim',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                '3 / 12 qoʻlga kiritildi',
                style: TextStyle(
                  color: Color(0xFF949494),
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),

          // Gorizontal scroll ko'rinishidagi yutuqlar ro'yxati
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _buildAchievementBadge(
                  emoji: '🏆',
                  title: 'Birinchi dars',
                  subtitle: '15 Oktyabr',
                  bg: const Color(0xFFFAEEDA),
                  border: const Color(0xFFFD9900),
                  textCol: const Color(0xFF7A3206),
                ),
                const SizedBox(width: 10),
                _buildAchievementBadge(
                  emoji: '🔥',
                  title: 'Hafta jangchisi',
                  subtitle: '20 Oktyabr',
                  bg: const Color(0xFFFAEEDA),
                  border: const Color(0xFFFD9900),
                  textCol: const Color(0xFF7A3206),
                ),
                const SizedBox(width: 10),
                _buildAchievementBadge(
                  emoji: '📚',
                  title: 'Kitobsevar',
                  subtitle: '8 / 10 darslar',
                  bg: const Color(0xFFF8F9FB),
                  border: const Color(0x337F76DC),
                  textCol: Colors.black,
                  hasProgress: true,
                  progressVal: 0.8,
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  // Kichik yutuq burchagi (Badge)
  Widget _buildAchievementBadge({
    required String emoji,
    required String title,
    required String subtitle,
    required Color bg,
    required Color border,
    required Color textCol,
    bool hasProgress = false,
    double progressVal = 0.0,
  }) {
    return Container(
      width: 105,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: border),
      ),
      child: Column(
        children: [
          Text(emoji, style: const TextStyle(fontSize: 22)),
          const SizedBox(height: 6),
          Text(
            title,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: textCol,
              fontSize: 10,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 3),
          if (hasProgress) ...[
            Container(
              width: 50,
              height: 4,
              decoration: BoxDecoration(
                color: const Color(0xFFE8E8E8),
                borderRadius: BorderRadius.circular(2),
              ),
              child: FractionallySizedBox(
                alignment: Alignment.centerLeft,
                widthFactor: progressVal,
                child: Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFF7F77DD),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 3),
            Text(
              subtitle,
              style: const TextStyle(
                color: Color(0xFF7F77DD),
                fontSize: 8,
                fontWeight: FontWeight.bold,
              ),
            ),
          ] else ...[
            Text(
              subtitle,
              style: const TextStyle(
                color: Color(0xFF949494),
                fontSize: 8,
              ),
            ),
          ],
        ],
      ),
    );
  }

  // Sozlamalar paneli
  Widget _buildSettingsPanel() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFE8E8E8)),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          // Bildirishnoma sozlamasi (Switch)
          ListTile(
            leading: const Text('🔔', style: TextStyle(fontSize: 18)),
            title: const Text(
              'Xabarlar va Eslatmalar',
              style: TextStyle(
                color: Colors.black,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
            subtitle: const Text(
              'Eslatmalarni boshqarish',
              style: TextStyle(color: Color(0xFF949494), fontSize: 10),
            ),
            trailing: Switch(
              value: _notificationEnabled,
              activeColor: const Color(0xFF7F77DD),
              onChanged: (val) {
                setState(() {
                  _notificationEnabled = val;
                });
              },
            ),
          ),
          const Divider(height: 1, color: Color(0xFFF2F2F2)),

          // Qorong'u rejim sozlamasi
          ListTile(
            leading: const Text('🌙', style: TextStyle(fontSize: 18)),
            title: const Text(
              'Tungi rejim',
              style: TextStyle(
                color: Colors.black,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
            subtitle: const Text(
              'Qorongʻu interfeysga oʻtish',
              style: TextStyle(color: Color(0xFF949494), fontSize: 10),
            ),
            trailing: Switch(
              value: _darkModeEnabled,
              activeColor: const Color(0xFF7F77DD),
              onChanged: (val) {
                setState(() {
                  _darkModeEnabled = val;
                });
              },
            ),
          ),
          const Divider(height: 1, color: Color(0xFFF2F2F2)),

          // Tilni almashtirish sozlamasi
          ListTile(
            leading: const Text('🌐', style: TextStyle(fontSize: 18)),
            title: const Text(
              'Tizim tili',
              style: TextStyle(
                color: Colors.black,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
            subtitle: const Text(
              'Oʻzbekcha oʻrnatilgan',
              style: TextStyle(color: Color(0xFF949494), fontSize: 10),
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: const [
                Text(
                  'Oʻzbekcha',
                  style: TextStyle(
                    color: Color(0xFF7F77DD),
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(width: 4),
                Icon(Icons.chevron_right_rounded, color: Color(0xFFE1E1E1), size: 18),
              ],
            ),
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Hozirda faqat oʻzbek tili mavjud!'),
                  duration: Duration(seconds: 1),
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
          ),
          const Divider(height: 1, color: Color(0xFFF2F2F2)),

          // Qo'llab quvvatlash sozlamasi
          ListTile(
            leading: const Text('ℹ️', style: TextStyle(fontSize: 18)),
            title: const Text(
              'Yordam va Aloqa',
              style: TextStyle(
                color: Colors.black,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
            subtitle: const Text(
              'Biz bilan bogʻlanish paneli',
              style: TextStyle(color: Color(0xFF949494), fontSize: 10),
            ),
            trailing: const Icon(Icons.chevron_right_rounded, color: Color(0xFFE1E1E1), size: 18),
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Telegram orqali bogʻlaning: @maktab_support'),
                  duration: Duration(seconds: 2),
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
          ),
          const Divider(height: 1, color: Color(0xFFF2F2F2)),

          // Profildan chiqish tugmasi
          ListTile(
            leading: const Text('🚪', style: TextStyle(fontSize: 18)),
            title: const Text(
              'Profildan chiqish',
              style: TextStyle(
                color: Color(0xFFFA2B36),
                fontSize: 13,
                fontWeight: FontWeight.w900,
              ),
            ),
            subtitle: const Text(
              'Akkauntdan xavfsiz chiqish',
              style: TextStyle(color: Color(0xFFFA2B36), fontSize: 10),
            ),
            onTap: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  title: const Text(
                    'Profildan chiqish',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  content: const Text('Haqiqatdan ham akkauntdan chiqmoqchimisiz?'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Bekor qilish'),
                    ),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFFA2B36),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: () {
                        Navigator.pop(context);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Hozirgi profil seansdan chiqarildi.'),
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                      },
                      child: const Text('Chiqish'),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }


  // Maktab AI versiyasi va ma'lumotlari
  Widget _buildFooterVersion() {
    return Column(
      children: const [
        Text(
          'Maktab AI oʻquv tizimi',
          style: TextStyle(
            color: Color(0xB2949393),
            fontSize: 10,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 2),
        Text(
          'Versiya v1.0.2',
          style: TextStyle(
            color: Color(0xB2949393),
            fontSize: 9,
          ),
        ),
      ],
    );
  }
}
