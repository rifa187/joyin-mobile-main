import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../core/app_colors.dart';
import '../../core/user_session.dart';
import '../../widgets/buttons.dart'; // untuk FilledWideBtn (tombol primer)
import '../../widgets/gaps.dart';
import 'landing_drawer.dart';
import 'sections.dart';
import '../auth/login_page.dart';
import '../auth/register_page.dart';

class JoyinPage extends StatefulWidget {
  const JoyinPage({super.key});
  @override
  State<JoyinPage> createState() => _JoyinPageState();
}

class _JoyinPageState extends State<JoyinPage> {
  static const _drawerW = 265.0;
  bool _open = false, _press = false;
  int _selected = 0;
  final _sc = ScrollController();
  final _pricingKey = GlobalKey();

  void _toggle() => setState(() => _open = !_open);

  Future<void> _goTop() async => _sc.hasClients
      ? _sc.animateTo(
          0,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOutCubic,
        )
      : null;

  Future<void> _goPricing() async {
    final ctx = _pricingKey.currentContext;
    if (ctx != null) {
      await Scrollable.ensureVisible(
        ctx,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOutCubic,
        alignment: .02,
      );
    }
  }

  void _select(int i) {
    setState(() {
      _selected = i;
      _open = false;
    });
    
    // Check if user is selecting 'Paket' (index 1) and redirect to login if not authenticated
    if (i == 1 && !UserSession.instance.isLoggedIn) {
      Navigator.of(context).pushNamed('/login');
      return;
    }
    
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (i == 0) _goTop();
      if (i == 1) _goPricing();
    });
  }

  @override
  Widget build(BuildContext context) {
    final s = MediaQuery.of(context).size;
    final topPad = MediaQuery.of(context).padding.top;
    final heroH = s.height;
    final baseMascot = (s.width * .86).clamp(260.0, 380.0);
    final leftSize = baseMascot * .9;
    final rightSize = baseMascot * 1.1;

    return Scaffold(
      backgroundColor: const Color(0xFFF4F6F9),
      body: Stack(children: [
        SingleChildScrollView(
          controller: _sc,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // ================= HERO =================
              SizedBox(
                height: heroH,
                child: Stack(clipBehavior: Clip.hardEdge, children: [
                  const Positioned.fill(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                          colors: [AppColors.grad1, AppColors.grad2, AppColors.grad3],
                          stops: [0, .55, 1],
                        ),
                      ),
                    ),
                  ),

                  // Maskot kiri (mirror) — pakai diagonal3Values
                  Positioned(
                    left: -100,
                    top: topPad + 20,
                    child: Transform.rotate(
                      angle: 50 * math.pi / 180,
                      child: Transform(
                        alignment: Alignment.center,
                        transform: Matrix4.diagonal3Values(-1.0, 1.0, 1.0),
                        child: SizedBox(
                          width: leftSize,
                          height: leftSize,
                          child: Image.asset('assets/images/maskot_kiri.png'),
                        ),
                      ),
                    ),
                  ),

                  // Maskot kanan
                  Positioned(
                    right: -150,
                    top: topPad - 20,
                    child: Transform.rotate(
                      angle: -40 * math.pi / 180,
                      child: SizedBox(
                        width: rightSize,
                        height: rightSize,
                        child: Image.asset('assets/images/maskot_kanan.png'),
                      ),
                    ),
                  ),

                  // Hamburger
                  Positioned(
                    top: topPad + 8,
                    left: 10,
                    child: GestureDetector(
                      onTapDown: (_) => setState(() => _press = true),
                      onTapCancel: () => setState(() => _press = false),
                      onTapUp: (_) {
                        setState(() => _press = false);
                        _toggle();
                      },
                      child: SizedBox(
                        width: 36,
                        height: 32,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            _line(_press ? AppColors.grad1 : Colors.white),
                            gap(4),
                            _line(_press ? AppColors.grad1 : Colors.white),
                            gap(4),
                            _line(_press ? AppColors.grad1 : Colors.white),
                          ],
                        ),
                      ),
                    ),
                  ),

                  // Hero content
                  Positioned(
                    left: 22,
                    right: 22,
                    bottom: 36,
                    child: Column(children: [
                      const Text(
                        'Chatbot Pintar Joyin,\nBalesin Chat Otomatis\nTanpa Ribet',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                          height: 1.35,
                        ),
                      ),
                      gap(12),
                      const SizedBox(
                        width: 260,
                        child: Text(
                          'Dengan chatbot AI, kamu nggak perlu nunggu lama lagi. Semua jawaban langsung tersedia dalam hitungan detik!',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Color(0xFF505050),
                            fontSize: 11.5,
                            height: 1.35,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      gap(18),

                      // Tombol primer (dari widgets/buttons.dart)
                      const FilledWideBtn('Ayo Mulai'),
                      gap(10),

                      // Tombol sekunder lokal (putih + teks biru gelap)
                      const _SecondaryWideBtn('Pelajari Lebih Lanjut'),
                    ]),
                  ),
                ]),
              ),
              gap(20),

              // ================= SECTIONS =================
              const _LandingSections(pricingKey: null), // placeholder aman

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: FeatureSection(
                  title: 'Kenapa harus pakai chatbot ini?',
                  gapH: 14,
                  bottom: 22,
                  items: const [
                    FeatureItem(Icons.bolt_outlined, 'Respons Kilat',
                        'Jawaban langsung keluar dalam hitungan detik. Gak pake tunggu-tungguhan.'),
                    FeatureItem(Icons.access_time_outlined, 'Aktif 24/7',
                        'Chatbot ini gak kenal kata libur. Mau nanya tengah malam pun tetap dilayani.'),
                    FeatureItem(Icons.all_inbox_outlined, 'Multitasking',
                        'Bisa bantu banyak orang sekaligus tanpa kewalahan. Semua dilayani barengan!'),
                    FeatureItem(Icons.emoji_emotions_outlined, 'Ramah & Sabar',
                        'Bisa diajak ngobrol santai tanpa takut di-judge. Gak bosenan jawab berkali-kali.'),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: FeatureSection(
                  gapH: 14,
                  bottom: 28,
                  items: const [
                    FeatureItem(Icons.savings_outlined, 'Hemat Biaya',
                        'Gak perlu banyak tim CS. Otomatisasi bikin efisien dan praktis.'),
                    FeatureItem(Icons.verified_outlined, 'Jawaban Akurat',
                        'Dibekali AI yang pintar, hasilnya konsisten walau ditanya berkali-kali.'),
                    FeatureItem(Icons.tune_outlined, 'Bisa Disesuaikan',
                        'Gaya formal, santai, atau receh? Semua bisa diatur biar sesuai brand.'),
                    FeatureItem(Icons.chat_bubble_outline, 'Full Power di WhatsApp',
                        'Optimalkan performa chat WhatsApp. Balas pelanggan otomatis tanpa delay.'),
                  ],
                ),
              ),
              const Padding(
                padding: EdgeInsets.fromLTRB(16, 4, 16, 28),
                child: WhatYouGetSection(),
              ),
              Padding(
                key: _pricingKey,
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 28),
                child: const PricingSection(),
              ),

              // >>>>>> BAGIAN KOMENTAR YANG BARU
              const Padding(
                padding: EdgeInsets.fromLTRB(12, 0, 12, 24),
                child: TestimonialSection(),
              ),

              const Padding(
                padding: EdgeInsets.fromLTRB(16, 6, 16, 26),
                child: AskFaqSection(),
              ),
              const BigCtaSection(),
              const FooterSection(),
            ],
          ),
        ),

        // ================= DRAWER =================
        if (_open)
          Positioned.fill(
            child: Row(children: [
              const SizedBox(width: _drawerW),
              Expanded(
                child: GestureDetector(
                  onTap: _toggle,
                  child: Container(color: AppColors.scrim),
                ),
              ),
            ]),
          ),
        AnimatedPositioned(
          duration: const Duration(milliseconds: 240),
          curve: Curves.easeOutCubic,
          top: 0,
          bottom: 0,
          left: _open ? 0 : -_drawerW - 12,
          child: LandingDrawer(
            width: _drawerW,
            selected: _selected,
            onSelect: _select,
            onLogin: () => _goTo(const LoginPage()),
            onRegister: () => _goTo(const RegisterPage()),
          ),
        ),
      ]),
    );
  }

  void _goTo(Widget page) {
    setState(() => _open = false);
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => page));
  }

  Widget _line(Color c) => Container(
        width: 26,
        height: 3.5,
        decoration: BoxDecoration(color: c, borderRadius: BorderRadius.circular(999)),
      );
}

// (opsional) placeholder supaya IDE tak complain ketika key null
class _LandingSections extends StatelessWidget {
  final Key? pricingKey;
  const _LandingSections({this.pricingKey});
  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}

/// Tombol sekunder lokal agar tampil sama seperti desain
class _SecondaryWideBtn extends StatelessWidget {
  final String text;
  const _SecondaryWideBtn(this.text);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: const Color(0xFF1F3A60),
          elevation: 1,
          shadowColor: const Color(0x33000000),
          padding: const EdgeInsets.symmetric(vertical: 13),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        ),
        child: Text(
          text,
          style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
        ),
      ),
    );
  }
}

