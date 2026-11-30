import 'package:material_ui/material_ui.dart';

void main() => runApp(const MyApp());

// Màu lấy từ Figma
const kBg = Color(0xFFF8FAFC);
const kDark = Color(0xFF0F172A);
const kGrey = Color(0xFF64748B);
const kSlate = Color(0xFF475569);
const kBorder = Color(0xFFE2E8F0);
const kLight = Color(0xFFF1F5F9);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.light,
        scaffoldBackgroundColor: kBg,
        fontFamily: 'Inter',
      ),
      home: const ProfileScreen(),
    );
  }
}

TextStyle inter(double size, FontWeight weight, Color color, [double? lineHeight]) =>
    TextStyle(
      fontFamily: 'Inter',
      fontSize: size,
      fontWeight: weight,
      color: color,
      height: lineHeight == null ? null : lineHeight / size,
    );

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 44, 24, 36),
        child: Column(
          children: [
            _topBar(),
            const SizedBox(height: 24),
            _header(),
            const SizedBox(height: 24),
            _stats(),
            const SizedBox(height: 24),
            _about(),
            const SizedBox(height: 24),
            _skills(),
            const SizedBox(height: 24),
            _projects(),
            const SizedBox(height: 24),
            _contact(),
          ],
        ),
      ),
    );
  }

  // 1. Thanh trên cùng: nút Back - tiêu đề - nút Share
  Widget _topBar() {
    Widget squareButton(IconData icon) => Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: kBorder),
            borderRadius: BorderRadius.circular(12),
          ),
          child: IconButton(
            onPressed: () {},
            icon: Icon(icon, size: 20, color: kDark),
          ),
        );

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        squareButton(Icons.arrow_back_ios_new),
        Text('Profile', style: inter(18, FontWeight.bold, kDark)),
        squareButton(Icons.share),
      ],
    );
  }

  // 2. Avatar + tên + chức danh + địa điểm
  Widget _header() {
    return Column(
      children: [
        SizedBox(
          width: 140,
          height: 140,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Container(
                decoration: const BoxDecoration(color: kBorder, shape: BoxShape.circle),
              ),
              ClipOval(
                child: Image.asset('assets/images/avatar.png',
                    width: 134, height: 134, fit: BoxFit.cover),
              ),
              Positioned(
                right: 6,
                bottom: 6,
                child: Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: const Color(0xFF0284C7),
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 3),
                  ),
                  child: const Icon(Icons.check, size: 16, color: Colors.white),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Text('Alex Rivers', style: inter(24, FontWeight.w800, kDark)),
        const SizedBox(height: 8),
        Text('Lead Mobile Engineer', style: inter(15, FontWeight.w500, kGrey)),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          decoration: BoxDecoration(
            color: kLight,
            border: Border.all(color: kBorder),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.location_on, size: 14, color: kSlate),
              const SizedBox(width: 6),
              Text('Tokyo, Japan', style: inter(13, FontWeight.w600, kSlate)),
            ],
          ),
        ),
      ],
    );
  }

  // 3. Thẻ thống kê
  Widget _stats() {
    Widget stat(String value, String label) => Expanded(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(value, style: inter(20, FontWeight.bold, kDark)),
              const SizedBox(height: 4),
              Text(label, style: inter(12, FontWeight.w500, kGrey)),
            ],
          ),
        );
    const divider = SizedBox(height: 28, child: VerticalDivider(width: 1, thickness: 1, color: kBorder));

    return Container(
      height: 78,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: kLight),
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(color: Color(0x0D0F1729), offset: Offset(0, 8), blurRadius: 18),
        ],
      ),
      child: Row(
        children: [
          stat('148', 'Projects'),
          divider,
          stat('9 Yrs', 'Experience'),
          divider,
          stat('4.9', 'Rating'),
        ],
      ),
    );
  }

  Widget _heading(String text) => Text(text, style: inter(17, FontWeight.bold, kDark));

  // 4. Giới thiệu
  Widget _about() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _heading('About Me'),
        const SizedBox(height: 8),
        Text(
          'Passionate Lead Mobile Engineer specialized in Flutter, Dart, and building '
          'high-performance cross-platform applications. Focused on elegant architecture, '
          'intuitive UX, and design systems.',
          style: inter(14, FontWeight.w400, kSlate, 21),
        ),
      ],
    );
  }

  // 5. Kỹ năng (Wrap tự xuống dòng)
  Widget _skills() {
    Widget chip(IconData icon, String label, Color bg, Color fg) => Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(14)),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 16, color: fg),
              const SizedBox(width: 6),
              Text(label, style: inter(13, FontWeight.w600, fg)),
            ],
          ),
        );

    return SizedBox(
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _heading('Skills & Expertise'),
          const SizedBox(height: 10),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              chip(Icons.flutter_dash, 'Flutter', const Color(0xFFE0F2FE), const Color(0xFF0369A1)),
              chip(Icons.code, 'Dart', const Color(0xFFDCFCE7), const Color(0xFF15803D)),
              chip(Icons.layers, 'Clean Arch', const Color(0xFFFFE4E6), const Color(0xFFBE123C)),
              chip(Icons.design_services, 'UI/UX', const Color(0xFFF3E8FF), const Color(0xFF7E22CE)),
              chip(Icons.local_fire_department, 'Firebase', const Color(0xFFFEF3C7), const Color(0xFFB45309)),
            ],
          ),
        ],
      ),
    );
  }

  // 6. Dự án nổi bật: 2 thẻ chia đều bằng Expanded
  Widget _projects() {
    Widget card(String image, String title, String subtitle) => Expanded(
          child: Container(
            height: 145,
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: kBorder),
              borderRadius: BorderRadius.circular(16),
              boxShadow: const [
                BoxShadow(color: Color(0x0A0F1729), offset: Offset(0, 4), blurRadius: 10),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.asset(image, height: 85, width: double.infinity, fit: BoxFit.cover),
                Padding(
                  padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: inter(13, FontWeight.bold, kDark)),
                      const SizedBox(height: 2),
                      Text(subtitle, style: inter(12, FontWeight.w500, kGrey, 16)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _heading('Featured Projects'),
        const SizedBox(height: 12),
        Row(
          children: [
            card('assets/images/eshop.png', 'E-Shop Flutter', 'Mobile App • 2026'),
            const SizedBox(width: 12),
            card('assets/images/crypto.png', 'Crypto Vault', 'Finance • Clean Arch'),
          ],
        ),
      ],
    );
  }

  // 7. Thẻ liên hệ
  Widget _contact() {
    Widget row(IconData icon, String text, {bool title = false}) => InkWell(
          onTap: () {},
          child: Container(
            height: 62,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    color: title ? kLight : kBg,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(icon, size: 20, color: title ? const Color(0xFF334155) : kSlate),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Text(
                    text,
                    style: title
                        ? inter(14, FontWeight.bold, kDark)
                        : inter(14, FontWeight.w500, const Color(0xFF334155)),
                  ),
                ),
                const Icon(Icons.chevron_right, size: 20, color: kGrey),
              ],
            ),
          ),
        );
    const divider = Divider(height: 1, thickness: 1, color: kLight);

    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: kBorder),
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(color: Color(0x0A0F1729), offset: Offset(0, 4), blurRadius: 12),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: Column(
          children: [
            row(Icons.alternate_email, 'Contact Information', title: true),
            divider,
            row(Icons.email, 'alex.rivers@email.com'),
            divider,
            row(Icons.phone, '+81 (90) 1234-5678'),
          ],
        ),
      ),
    );
  }
}
