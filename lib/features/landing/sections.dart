import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/app_colors.dart';
import '../../core/user_session.dart';
import '../../widgets/gaps.dart';

/// ===================== FEATURE LIST =====================

class FeatureItem {
  final IconData icon;
  final String title, desc;
  const FeatureItem(this.icon, this.title, this.desc);
}

class FeatureSection extends StatelessWidget {
  final String? title;
  final List<FeatureItem> items;
  final double gapH, bottom;
  const FeatureSection({super.key, this.title, required this.items, this.gapH = 12, this.bottom = 0});

  @override
  Widget build(BuildContext context) => Padding(
        padding: EdgeInsets.only(bottom: bottom),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          if (title != null) ...[
            Text(title!, style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w700, color: const Color(0xFF0F172A))),
            gap(14),
          ],
          for (int i = 0; i < items.length; i++) ...[
            _FeatureCard(item: items[i]),
            if (i != items.length - 1) gap(gapH),
          ],
        ]),
      );
}

class _FeatureCard extends StatelessWidget {
  final FeatureItem item;
  const _FeatureCard({required this.item});

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.tealBorder, width: 1.4),
          boxShadow: [BoxShadow(color: const Color(0x1A000000), blurRadius: 8, offset: const Offset(0, 2))],
        ),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: AppColors.teal.withAlpha(26), // ~10%
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppColors.teal.withAlpha(90)), // ~35%
            ),
            child: Icon(item.icon, size: 22, color: AppColors.teal),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(item.title,
                  style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w700, color: const Color(0xFF0F172A), height: 1.25)),
              gap(6),
              Text(item.desc, style: GoogleFonts.poppins(fontSize: 12, color: const Color(0xFF475569), height: 1.5)),
            ]),
          ),
        ]),
      );
}

/// ===================== WHAT YOU GET =====================

class WhatYouGetSection extends StatelessWidget {
  const WhatYouGetSection({super.key});
  static const items = [
    ['Joyin Personality', 'Atur gaya ngobrol si Joyin biar sesuai karakter bisnismu—ramah, formal, santai? Bisa semua!'],
    ['Knowledge Base', 'Simpan semua info penting soal produk atau layananmu, biar Joyin bisa jawab dengan tepat.'],
    ['Auto-Ignore List', 'Mau skip nomor spam atau iseng? Joyin bisa diatur buat ngeblok otomatis.'],
    ['Online 24/7', 'Joyin selalu siap jawab chat pelanggan kapan pun, bahkan saat kamu lagi tidur!'],
  ];

  @override
  Widget build(BuildContext context) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('Yang Kamu Dapatkan di Joyin', style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w700, color: const Color(0xFF0F172A))),
        gap(12),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [BoxShadow(color: const Color(0x1A000000), blurRadius: 10, offset: const Offset(0, 4))],
          ),
          clipBehavior: Clip.antiAlias,
          child: AspectRatio(aspectRatio: 16 / 10.5, child: Image.asset('assets/images/joyin_semua.png', fit: BoxFit.cover)),
        ),
        gap(18),
        for (final it in items) ...[
          RichText(
            text: TextSpan(style: GoogleFonts.poppins(fontSize: 13, height: 1.55, color: const Color(0xFF334155)), children: [
              TextSpan(text: '${it[0]}\n', style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.teal)),
              TextSpan(text: it[1]),
            ]),
          ),
          gap(14),
        ],
      ]);
}

/// ===================== PRICING =====================

class PricingSection extends StatelessWidget {
  const PricingSection({super.key});

  static const packages = [
    ('Paket Basic', 'Rp 49.000', [Color(0xFF8154F3), Color(0xFF49D4C1), Color(0xFFE3F176)], [
      '300 percakapan/bulan',
      'Balasan otomatis 24/7',
      'Integrasi WhatsApp mudah',
      'Template balasan standar',
      'Statistik bulanan sederhana',
      'FAQ dasar bawaan'
    ]),
    ('Paket Pro', 'Rp 99.000', [Color(0xFF3AC6B7), Color(0xFFE0F176)], [
      '1.000 percakapan/bulan',
      'Balasan otomatis 24/7',
      'Template balasan custom',
      'Auto-update FAQ produk',
      'Statistik & insight pelanggan',
      'Notifikasi chat masuk',
      'Pesan sambutan personal'
    ]),
    ('Paket Bisnis', 'Rp 199.000', [Color(0xFFE5EF68), Color(0xFF3ED0B3)], [
      '5.000 percakapan/bulan',
      'Multi-admin WhatsApp',
      'Balasan otomatis 24/7',
      'Template balasan premium',
      'FAQ otomatis & terjadwal',
      'Pesan terjadwal promosi',
      'Laporan mingguan lengkap',
      'Prioritas dukungan teknis'
    ]),
    ('Paket Enterprise', 'Rp 499.000', [Color(0xFF45D0B7), Color(0xFF9A56F4)], [
      'Chat tanpa batas',
      'Integrasi WhatsApp API penuh',
      'Balasan otomatis 24/7',
      'Statistik real-time & export data',
      'Multi-admin + manajemen tim',
      'Laporan custom & konsultasi setup',
      'Prioritas dukungan & SLA support',
      'Integrasi sistem internal (CRM/API)'
    ]),
  ];

  @override
  Widget build(BuildContext context) => Column(children: [
        Text('Temukan Paket yang Paling Cocok untukmu',
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w700, color: const Color(0xFF0F172A))),
        gap(6),
        Text(
          'Joyin punya pilihan paket yang fleksibel buat segala kebutuhan. Mau yang simpel atau lengkap? Tinggal pilih, Joyin yang bantuin!',
          textAlign: TextAlign.center,
          style: GoogleFonts.poppins(fontSize: 12, color: const Color(0xFF475569), height: 1.5),
        ),
        gap(18),
        for (final p in packages) ...[
          _PricingCard(title: p.$1, price: p.$2, headerColors: p.$3, bullets: p.$4),
          gap(18),
        ],
      ]);
}

class _PricingCard extends StatelessWidget {
  final String title, price;
  final List<String> bullets;
  final List<Color> headerColors;
  const _PricingCard({required this.title, required this.price, required this.bullets, required this.headerColors});

  @override
  Widget build(BuildContext context) => Container(
        decoration: BoxDecoration(
          gradient: const LinearGradient(colors: [Color(0xFFFFBE5E), Color(0xFFB100FF)], begin: Alignment.topCenter, end: Alignment.bottomCenter),
          borderRadius: BorderRadius.circular(18),
          boxShadow: [BoxShadow(color: const Color(0x1A000000), blurRadius: 10, offset: const Offset(0, 4))],
        ),
        padding: const EdgeInsets.all(1.6),
        child: Container(
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
              child: Container(
                height: 140,
                padding: const EdgeInsets.symmetric(horizontal: 18),
                decoration: BoxDecoration(gradient: LinearGradient(colors: headerColors, begin: Alignment.topLeft, end: Alignment.bottomRight)),
                child: Center(
                  child: Column(mainAxisSize: MainAxisSize.min, children: [
                    Text(title, textAlign: TextAlign.center, style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.w700, color: Colors.white)),
                    gap(6),
                    Wrap(spacing: 4, alignment: WrapAlignment.center, children: [
                      Text(price, style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w700, color: Colors.white)),
                      Text('/ Bulan', style: GoogleFonts.poppins(fontSize: 12.5, fontWeight: FontWeight.w600, color: Colors.white.withAlpha(230))),
                    ]),
                  ]),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 14, 18, 18),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                for (int i = 0; i < bullets.length; i++) ...[
                  Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    const Padding(padding: EdgeInsets.only(top: 2.5), child: Icon(Icons.check, size: 18, color: Color(0xFF22C55E))),
                    const SizedBox(width: 10),
                    Expanded(child: Text(bullets[i], style: GoogleFonts.poppins(fontSize: 13, height: 1.5, color: const Color(0xFF111827)))),
                  ]),
                  if (i != bullets.length - 1) gap(10),
                ],
                gap(18),
                Center(
                  child: SizedBox(
                    width: 180,
                    height: 42,
                    child: ElevatedButton(
                      onPressed: () {
                        _handlePackageSelection(context);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFFFB400),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        elevation: 0,
                      ),
                      child: Text('Pilih ${title.split(' ').last}', style: GoogleFonts.poppins(fontWeight: FontWeight.w700, fontSize: 13.5)),
                    ),
                  ),
                ),
              ]),
            ),
          ]),
        ),
      );

  void _handlePackageSelection(BuildContext context) {
    // Check if user is logged in
    if (!UserSession.instance.isLoggedIn) {
      // Navigate to login page if not logged in
      Navigator.of(context).pushNamed('/login');
    } else {
      // If logged in, proceed with package selection
      // TODO: Implement actual package selection flow
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Pemilihan paket akan dilanjutkan...')),
      );
    }
  }
}

/// ===================== TESTIMONIALS (Slider) =====================

class _Testi {
  final String name, role, text, avatar, initial;
  const _Testi({
    required this.name,
    required this.role,
    required this.text,
    required this.avatar,
    required this.initial,
  });
}

class TestimonialSection extends StatefulWidget {
  const TestimonialSection({super.key});

  @override
  State<TestimonialSection> createState() => _TestimonialSectionState();
}

class _TestimonialSectionState extends State<TestimonialSection> {
  late final PageController _pc;
  late int _page;
  final items = const <_Testi>[
    _Testi(
      name: 'Ahmad Afif',
      role: 'Freelancer & Designer',
      text: 'Hasil chatbot terasa banget ngebantu pas toko lagi ramai. Pertanyaan umum langsung dijawab, pelanggan puas!',
      avatar: 'assets/images/ava_afif.png',
      initial: 'A',
    ),
    _Testi(
      name: 'Yayapiv',
      role: 'Seller Online',
      text: 'Orderan tetap tertangani karena jawaban otomatisnya cepat. Aku bisa fokus pengiriman!',
      avatar: 'assets/images/ava_yaya.png',
      initial: 'Y',
    ),
    _Testi(
      name: 'Dea Amalia',
      role: 'Reseller',
      text: 'Support pelanggan lebih responsif. Chat yang masuk terjawab rapi tanpa ribet.',
      avatar: 'assets/images/ava_dea.png',
      initial: 'D',
    ),
  ];

  // buat "endless": mulai dari halaman tengah
  late final int _initial = 10000 ~/ items.length * items.length; // kelipatan items.length
  @override
  void initState() {
    super.initState();
    _pc = PageController(viewportFraction: .86, initialPage: _initial);
    _page = _initial;
  }

  @override
  void dispose() {
    _pc.dispose();
    super.dispose();
  }

  void _goto(int target) {
    _pc.animateToPage(target, duration: const Duration(milliseconds: 280), curve: Curves.easeOutCubic);
    _page = target;
  }

  void _next() => _goto(_page + 1);
  void _prev() => _goto(_page - 1);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text('Cerita dari Pengguna Joyin',
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w700, color: const Color(0xFF0F172A))),
        gap(6),
        Text(
          'Mereka udah ngerasain gimana Joyin bantuin bisnis sehari-hari. Dari yang baru mulai sampai yang udah jalan lama — semua punya cerita seru bareng Joyin!',
          textAlign: TextAlign.center,
          style: GoogleFonts.poppins(fontSize: 12, color: const Color(0xFF475569), height: 1.5),
        ),
        gap(16),

        SizedBox(
          height: 230,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Endless: itemCount = null → PageView.builder tak terbatas
              PageView.builder(
                controller: _pc,
                onPageChanged: (i) => _page = i,
                itemBuilder: (context, index) {
                  final data = items[index % items.length];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 6),
                    child: _TestimonialCard(data: data),
                  );
                },
              ),

              // Panah kiri/kanan — posisi menempel sisi, sedikit overlap
              Positioned(
                left: -2,
                child: _CircleArrow(icon: Icons.chevron_left, onTap: _prev),
              ),
              Positioned(
                right: -2,
                child: _CircleArrow(icon: Icons.chevron_right, onTap: _next),
              ),
            ],
          ),
        ),

        gap(14),
        TextButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.arrow_right_alt, color: AppColors.teal),
          label: Text('Lihat Seluruh Komentar',
              style: GoogleFonts.poppins(color: AppColors.teal, fontWeight: FontWeight.w600)),
          style: TextButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            backgroundColor: const Color(0xFFE6F8F5),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
          ),
        ),
      ],
    );
  }
}

class _CircleArrow extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _CircleArrow({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      shape: const CircleBorder(side: BorderSide(color: AppColors.teal, width: 1.4)),
      elevation: 2,
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: SizedBox(
          width: 36,
          height: 36,
          child: Icon(icon, size: 22, color: const Color(0xFF0F172A)),
        ),
      ),
    );
  }
}

class _TestimonialCard extends StatelessWidget {
  final _Testi data;
  const _TestimonialCard({required this.data});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.teal.withAlpha(90)),
        boxShadow: [BoxShadow(color: const Color(0x1A000000), blurRadius: 10, offset: const Offset(0, 3))],
      ),
      child: Column(
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: const Color(0xFFE2E8F0),
                child: ClipOval(
                  child: Image.asset(
                    data.avatar,
                    width: 40,
                    height: 40,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Center(
                      child: Text(
                        data.initial,
                        style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w700, color: const Color(0xFF0F172A)),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(data.name, style: GoogleFonts.poppins(fontWeight: FontWeight.w800, fontSize: 15, color: const Color(0xFF0F172A))),
                  Text(data.role, style: GoogleFonts.poppins(fontWeight: FontWeight.w500, fontSize: 12, color: const Color(0xFF64748B))),
                ]),
              ),
            ],
          ),
          gap(10),
          Expanded(
            child: Align(
              alignment: Alignment.topLeft,
              child: Text(data.text, style: GoogleFonts.poppins(fontSize: 12, height: 1.5, color: const Color(0xFF111827))),
            ),
          ),
        ],
      ),
    );
  }
}

/// ===================== FAQ, CTA, FOOTER =====================

class AskFaqSection extends StatelessWidget {
  const AskFaqSection({super.key});
  @override
  Widget build(BuildContext context) => Column(children: [
        Text('Ingin bertanya?',
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w800, color: const Color(0xFF0F172A))),
        gap(6),
        RichText(
          textAlign: TextAlign.center,
          text: TextSpan(style: GoogleFonts.poppins(fontSize: 12.5, height: 1.6, color: const Color(0xFF6B7280)), children: const [
            TextSpan(text: 'Tim kami akan membantu anda memilih paket '),
            TextSpan(text: 'Joyin', style: TextStyle(color: AppColors.faqAccent, fontWeight: FontWeight.w700)),
            TextSpan(text: ' yang tepat untuk bisnis anda')
          ]),
        ),
        gap(14),
        OutlinedButton(
          style: OutlinedButton.styleFrom(
            side: const BorderSide(color: AppColors.faqAccent, width: 1.4),
            foregroundColor: AppColors.faqAccent,
          ),
          onPressed: () {},
          child: Text('Lihat FAQ', style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
        ),
      ]);
}

class BigCtaSection extends StatelessWidget {
  const BigCtaSection({super.key});
  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.fromLTRB(16, 28, 16, 36),
        color: AppColors.ctaPurple,
        child: Column(children: [
          Text('Yuk, bikin bisnis kamu makin\nberkembang!',
              textAlign: TextAlign.center, style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.w800, color: Colors.white, height: 1.25)),
          gap(10),
          Text(
            'Chatbot Joyin bukan sekadar balas pesan, tapi jadi asisten digital yang siap bantu jualan, melayani pelanggan, dan mendukung bisnismu sepanjang hari tanpa henti.',
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(fontSize: 13, height: 1.6, color: Colors.white70),
          ),
          gap(22),
          SizedBox(
            width: 260,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(backgroundColor: Colors.white, foregroundColor: AppColors.ctaPurple, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
              child: Text('Joyin sekarang', style: GoogleFonts.poppins(fontWeight: FontWeight.w700)),
            ),
          ),
        ]),
      );
}

class FooterSection extends StatelessWidget {
  const FooterSection({super.key});
  static const quick = ['Fitur', 'Reseller', 'Tentang Kami'];
  static const support = ['FAQ', 'Kebijakan dan Privasi', 'Syarat dan Ketentuan'];

  @override
  Widget build(BuildContext context) => Container(
        color: Colors.white,
        padding: const EdgeInsets.fromLTRB(16, 22, 16, 28),
        child: LayoutBuilder(builder: (c, con) {
          final twoCols = con.maxWidth >= 360;

          Widget col(String t, List<String> it) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(t, style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w800, color: const Color(0xFF0F172A))),
                gap(10),
                for (final s in it)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Text(s, style: GoogleFonts.poppins(fontSize: 12.5, color: const Color(0xFF374151), height: 1.45)),
                  ),
              ]);

          return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Image.asset('assets/images/logo_joyin.png', width: 92),
            gap(16),
            if (twoCols)
              Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Expanded(child: col('Quick Links', quick)),
                const SizedBox(width: 24),
                Expanded(child: col('Support', support)),
              ])
            else
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                col('Quick Links', quick),
                gap(14),
                col('Support', support),
              ]),
            gap(18),
            Text('Contact Us', style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w800, color: const Color(0xFF0F172A))),
            gap(10),
            _line(Icons.mail_outline, 'joyin.id@gmail.com'),
            gap(8),
            _line(Icons.phone, '+62 812-5472-9989'),
            gap(8),
            _line(Icons.schedule_outlined, 'Senin - Jumat, 09:00 - 17:00 WITA'),
          ]);
        }),
      );

  static Widget _line(IconData ic, String t) =>
      Row(children: [Icon(ic, size: 18, color: const Color(0xFF111827)), const SizedBox(width: 10), Expanded(child: Text(t, style: const TextStyle(color: Color(0xFF374151))))]);
}
