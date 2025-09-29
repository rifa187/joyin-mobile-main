import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/user_session.dart';
import '../../widgets/gaps.dart';
import 'dashboard_drawer.dart';
import 'edit_profile_sheet.dart';
import 'settings_page.dart'; // Import the new SettingsPage and SettingsView

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  static const _drawerW = 270.0;
  bool _open = false;
  int _selectedIndex = 0;

  void _toggle() => setState(() => _open = !_open);

  void _openProfileSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const EditProfileSheet(),
    );
  }

  Future<void> _onMenuTap(int index) async {
    _toggle(); // Close the drawer
    
    setState(() {
      _selectedIndex = index;
    });
    
    // Add navigation for other pages here if needed
    switch (index) {
      case 0:
        // Home page (current page)
        break;
      case 1:
        // Laporan page
        // TODO: Navigate to laporan page
        break;
      case 2:
        // Check if user is logged in before navigating to Paket Saya
        if (!UserSession.instance.isLoggedIn) {
          // Navigate to login page if not logged in
          Navigator.of(context).pushNamed('/login');
        } else {
          // Navigate to Paket Saya page
          // TODO: Implement actual Paket Saya page
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Navigating to Paket Saya page...')),
          );
        }
        break;
      case 3:
        // Pengaturan Bot page
        // TODO: Navigate to bot settings page
        break;
      default:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // BG gradasi penuh
          const _FullGradientBackground(),

          SafeArea(
            bottom: false,
            child: Column(
              children: [
                // Top bar
                SizedBox(
                  height: 56,
                  child: Row(
                    children: [
                      const _HamburgerBtn(),
                      const Spacer(),
                      GestureDetector(
                        onTap: _openProfileSheet,
                        child: const _ProfilePill(),
                      ),
                      const SizedBox(width: 8),
                    ],
                  ),
                ),

                // Body - Only show dashboard content if not on settings page
                if (_selectedIndex != 4)
                  Expanded(
                    child: SingleChildScrollView(
                      padding: EdgeInsets.zero, // jangan tambah padding bawah
                      child: Column(
                        children: [
                          const _GreetingOverGradient(),

                          // ===== Kartu putih dipanjangkan menutup bagian bawah =====
                          LayoutBuilder(
                            builder: (context, _) {
                              final mq = MediaQuery.of(context);
                              const topBar = 56.0;
                              const greetingH = 190.0;
                              const overlap = 18.0;
                              final screenH = mq.size.height;

                              final usedTop =
                                  mq.padding.top + topBar + greetingH - overlap;
                              final minCardHeight =
                                  (screenH - usedTop + mq.padding.bottom)
                                      .clamp(0, double.infinity);

                              return Transform.translate(
                                offset: const Offset(0, -overlap),
                                child: ConstrainedBox(
                                  constraints: BoxConstraints(
                                    minHeight: minCardHeight.toDouble(),
                                  ),
                                  child: Container(
                                    margin: const EdgeInsets.symmetric(
                                        horizontal: 2),
                                    width: double.infinity,
                                    decoration: const BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.only(
                                        topLeft: Radius.circular(20),
                                        topRight: Radius.circular(20),
                                      ),
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.fromLTRB(
                                          12, 14, 12, 16),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.stretch,
                                        children: [
                                          Center(
                                            child: Text(
                                              'Chat Masuk',
                                              style: GoogleFonts.poppins(
                                                fontSize: 14.5,
                                                fontWeight: FontWeight.w700,
                                                color: const Color(0xFF0F172A),
                                              ),
                                            ),
                                          ),
                                          gap(12),
                                          const _StatsRow(),
                                          gap(16),
                                          Center(
                                            child: Text(
                                              'Statistik Pengiriman Pesan',
                                              textAlign: TextAlign.center,
                                              style: GoogleFonts.poppins(
                                                fontSize: 15.5,
                                                fontWeight: FontWeight.w800,
                                                color: const Color(0xFF0F172A),
                                              ),
                                            ),
                                          ),
                                          gap(10),
                                          const _LegendRow(),
                                          gap(12),
                                          const _ChartPlaceholder(),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                if (_selectedIndex == 4) const Expanded(child: SettingsView()),
              ],
            ),
          ),

          // Overlay drawer
          if (_open)
            Positioned.fill(
              child: Row(
                children: [
                  const SizedBox(width: _drawerW),
                  Expanded(
                    child: GestureDetector(
                      onTap: _toggle,
                      child: Container(color: Colors.black12),
                    ),
                  ),
                ],
              ),
            ),

          // Drawer
          AnimatedPositioned(
            duration: const Duration(milliseconds: 240),
            curve: Curves.easeOutCubic,
            top: 0,
            bottom: 0,
            left: _open ? 0 : -_drawerW - 12,
            child: DashDrawer(
              width: _drawerW,
              selectedIndex: _selectedIndex,
              onClose: _toggle,
              onMenuTap: _onMenuTap,
              onLogout: () async {
                final nav = Navigator.of(context);
                await UserSession.instance.logout();
                if (!mounted) return;
                nav.pop();
              },
            ),
          ),
        ],
      ),
    );
  }
}

// ================== BG & TOP BAR ==================

class _FullGradientBackground extends StatelessWidget {
  const _FullGradientBackground();

  @override
  Widget build(BuildContext context) {
    return const Positioned.fill(
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF22C55E), Color(0xFF34D399), Color(0xFFEAB308)],
            stops: [0, .6, 1],
          ),
        ),
      ),
    );
  }
}

class _HamburgerBtn extends StatelessWidget {
  const _HamburgerBtn();

  @override
  Widget build(BuildContext context) {
    final state = context.findAncestorStateOfType<_DashboardPageState>();
    return IconButton(
      onPressed: state?._toggle,
      icon: const Icon(Icons.menu, color: Colors.white),
    );
  }
}

class _ProfilePill extends StatelessWidget {
  const _ProfilePill();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFE5E7EB)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: .08),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const CircleAvatar(
            radius: 14,
            backgroundColor: Color(0xFFF1F5F9),
            child: Icon(Icons.person, size: 16, color: Color(0xFF111827)),
          ),
          const SizedBox(width: 6),
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                ValueListenableBuilder<String?>(
                  valueListenable: UserSession.instance.displayName,
                  builder: (_, name, __) {
                    final displayName = (name?.trim().isEmpty ?? true) 
                        ? 'User' 
                        : name!;
                    return Text(
                      displayName,
                      style: GoogleFonts.poppins(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF111827),
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    );
                  },
                ),
                if (UserSession.instance.phone?.isNotEmpty == true)
                  Text(
                    UserSession.instance.phone!,
                    style: GoogleFonts.poppins(
                      fontSize: 9,
                      color: const Color(0xFF6B7280),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
              ],
            ),
          ),
          const SizedBox(width: 4),
          const Icon(Icons.keyboard_arrow_down_rounded,
              size: 18, color: Color(0xFF111827)),
        ],
      ),
    );
  }
}

class _GreetingOverGradient extends StatelessWidget {
  const _GreetingOverGradient();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 190,
      width: double.infinity,
      child: Stack(
        children: [
          Positioned(
            right: 12,
            bottom: -10,
            child: Image.asset(
              'assets/images/maskot_kiri.png',
              height: 180,
              fit: BoxFit.contain,
            ),
          ),
          Positioned(
            left: 16,
            right: 160,
            top: 8,
            child: ValueListenableBuilder<String?>(
              valueListenable: UserSession.instance.displayName,
              builder: (context, name, _) {
                final n = (name == null || name.trim().isEmpty)
                    ? 'Enter Your Name'
                    : name;
                
                List<InlineSpan> children = [
                  const TextSpan(
                    text: 'Selamat datang, ',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  TextSpan(
                    text: '$n\n',
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFFFFF59D),
                    ),
                  ),
                  const TextSpan(
                    text: 'Joyin siap nemenin bisnismu.',
                    style: TextStyle(fontSize: 16),
                  ),
                ];
                
                return RichText(
                  text: TextSpan(
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      height: 1.35,
                    ),
                    children: children,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// ================== KONTEN ==================

class _StatsRow extends StatelessWidget {
  const _StatsRow();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, con) {
        const gap = 6.0;
        final cardW = (con.maxWidth - (2 * gap)) / 3;

        Widget stat({required Color bg, required Color bd}) {
          return SizedBox(
            width: cardW,
            height: 90,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: bg,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: bd, width: 1.4),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    '0',
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: const Color(0xFF111827),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Chat Bulanan',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      color: const Color(0xFF6B7280),
                    ),
                  ),
                ],
              ),
            ),
          );
        }

        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            stat(bg: const Color(0xFFE6FFFA), bd: const Color(0xFF94E3DA)),
            const SizedBox(width: gap),
            stat(bg: const Color(0xFFF2E8FF), bd: const Color(0xFFBFA7FF)),
            const SizedBox(width: gap),
            stat(bg: const Color(0xFFFFF3CD), bd: const Color(0xFFF8D491)),
          ],
        );
      },
    );
  }
}

class _LegendRow extends StatelessWidget {
  const _LegendRow();

  @override
  Widget build(BuildContext context) {
    Widget dot(Color c, String t) => Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 14,
              height: 14,
              decoration: BoxDecoration(
                color: c,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            const SizedBox(width: 8),
            Text(t, style: GoogleFonts.poppins(fontSize: 12.5)),
          ],
        );

    return Wrap(
      spacing: 18,
      runSpacing: 6,
      alignment: WrapAlignment.center,
      children: [
        dot(const Color(0xFF10B981), 'Dikirim'),
        dot(const Color(0xFFF59E0B), 'Dibaca'),
        dot(const Color(0xFFEF4444), 'Gagal'),
        dot(const Color(0xFF3B82F6), 'Terkirim'),
      ],
    );
  }
}

class _ChartPlaceholder extends StatelessWidget {
  const _ChartPlaceholder();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 280,
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFFFDFDFE),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE5E7EB)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: .03),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: const Center(
        child: Text(
          'Chart placeholder',
          style: TextStyle(color: Color(0xFF9CA3AF)),
        ),
      ),
    );
  }
}