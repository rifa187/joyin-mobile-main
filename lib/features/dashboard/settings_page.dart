import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/language_service.dart';
import '../../widgets/gaps.dart';
import 'edit_profile_page.dart';
import 'change_password_sheet.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Pengaturan',
          style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: const Color(0xFF0F172A),
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 18),
          onPressed: () => Navigator.of(context).pop(),
          color: const Color(0xFF0F172A),
        ),
      ),
      body: const _SettingsContent(),
    );
  }
}

class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return const _SettingsContent();
  }
}

class _SettingsContent extends StatefulWidget {
  const _SettingsContent();

  @override
  State<_SettingsContent> createState() => _SettingsContentState();
}

class _SettingsContentState extends State<_SettingsContent> {
  void _showLanguageDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        int selectedLangIndex = LanguageService.instance.currentLanguageIndex;
        return AlertDialog(
          title: Text(
            'Pilih Bahasa',
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF0F172A),
            ),
          ),
          content: StatefulBuilder(
            builder: (context, setState) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  RadioListTile<int>(
                    title: Text(
                      'Indonesia',
                      style: GoogleFonts.poppins(),
                    ),
                    value: 0,
                    groupValue: selectedLangIndex,
                    onChanged: (value) {
                      setState(() {
                        selectedLangIndex = value!;
                      });
                    },
                  ),
                  RadioListTile<int>(
                    title: Text(
                      'English',
                      style: GoogleFonts.poppins(),
                    ),
                    value: 1,
                    groupValue: selectedLangIndex,
                    onChanged: (value) {
                      setState(() {
                        selectedLangIndex = value!;
                      });
                    },
                  ),
                ],
              );
            },
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: Text(
                'Batal',
                style: GoogleFonts.poppins(
                  color: const Color(0xFF6B7280),
                ),
              ),
            ),
            TextButton(
              onPressed: () async {
                await LanguageService.instance
                    .changeLanguageByIndex(selectedLangIndex);
                Navigator.of(dialogContext).pop(); // Close dialog
                // Rebuild the settings page to reflect the language change
                this.setState(() {});
                // Show confirmation snackbar
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      selectedLangIndex == 0
                          ? 'Bahasa telah diubah ke Indonesia'
                          : 'Language has been changed to English',
                    ),
                    backgroundColor: const Color(0xFF10B981),
                  ),
                );
              },
              child: Text(
                'OK',
                style: GoogleFonts.poppins(
                  color: const Color(0xFF10B981),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Profile Section
            _SettingsSection(
              title: 'Profil',
              children: [
                _SettingsItem(
                  icon: Icons.person,
                  title: 'Edit Profil',
                  subtitle: 'Kelola informasi akun Anda',
                  onTap: (context) {
                    Navigator.of(context).push(MaterialPageRoute(
                      builder: (_) => const EditProfilePage(),
                    ));
                  },
                ),
                _SettingsItem(
                  icon: Icons.lock,
                  title: 'Ubah Kata Sandi',
                  subtitle: 'Ganti kata sandi akun Anda',
                  onTap: (context) {
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      useSafeArea: true,
                      backgroundColor: Colors.transparent,
                      builder: (_) => const ChangePasswordSheet(),
                    );
                  },
                ),
              ],
            ),
            gap(16),

            // App Settings Section
            _SettingsSection(
              title: 'Pengaturan Aplikasi',
              children: [
                _SettingsSwitch(
                  icon: Icons.notifications,
                  title: 'Notifikasi',
                  subtitle: 'Atur notifikasi aplikasi',
                  // TODO: Implement notification preferences
                  value: true,
                  onChanged: (value) {
                    // Handle notification toggle
                  },
                ),
                _SettingsSwitch(
                  icon: Icons.dark_mode,
                  title: 'Mode Gelap',
                  subtitle: 'Aktifkan mode gelap',
                  // TODO: Implement theme switching
                  value: false,
                  onChanged: (value) {
                    // Handle dark mode toggle
                  },
                ),
                _SettingsItem(
                  icon: Icons.language,
                  title: 'Bahasa',
                  subtitle: LanguageService.instance.getCurrentLanguageName(),
                  onTap: (context) {
                    // Show language selection dialog
                    _showLanguageDialog(context);
                  },
                ),
              ],
            ),
            gap(16),

            // About Section
            _SettingsSection(
              title: 'Tentang Aplikasi',
              children: [
                _SettingsItem(
                  icon: Icons.info,
                  title: 'Versi Aplikasi',
                  subtitle: '1.0.0',
                  onTap: (context) {},
                ),
                _SettingsItem(
                  icon: Icons.privacy_tip,
                  title: 'Kebijakan Privasi',
                  subtitle: 'Lihat kebijakan privasi kami',
                  onTap: (context) {
                    // TODO: Navigate to privacy policy
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Fitur kebijakan privasi akan segera hadir'),
                        backgroundColor: Colors.blue,
                      ),
                    );
                  },
                ),
                _SettingsItem(
                  icon: Icons.help_outline,
                  title: 'Bantuan',
                  subtitle: 'Pusat bantuan dan dukungan',
                  onTap: (context) {
                    // TODO: Navigate to help page
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Fitur bantuan akan segera hadir'),
                        backgroundColor: Colors.blue,
                      ),
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _SettingsSection extends StatelessWidget {
  final String title;
  final List<Widget> children;

  const _SettingsSection({
    required this.title,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE6EEF0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: Text(
              title,
              style: GoogleFonts.poppins(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: const Color(0xFF4B5563),
              ),
            ),
          ),
          ...children,
        ],
      ),
    );
  }
}

class _SettingsItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Function(BuildContext) onTap;

  const _SettingsItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: const Color(0xFFF3F4F6),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, size: 18, color: const Color(0xFF089981)),
      ),
      title: Text(
        title,
        style: GoogleFonts.poppins(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: const Color(0xFF0F172A),
        ),
      ),
      subtitle: Text(
        subtitle,
        style: GoogleFonts.poppins(
          fontSize: 12,
          color: const Color(0xFF6B7280),
        ),
      ),
      trailing: Icon(
        Icons.keyboard_arrow_right,
        color: const Color(0xFF6B7280),
        size: 20,
      ),
      onTap: () => onTap(context),
    );
  }
}

class _SettingsSwitch extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final bool value;
  final Function(bool) onChanged;

  const _SettingsSwitch({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SwitchListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      secondary: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: const Color(0xFFF3F4F6),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, size: 18, color: const Color(0xFF089981)),
      ),
      title: Text(
        title,
        style: GoogleFonts.poppins(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: const Color(0xFF0F172A),
        ),
      ),
      subtitle: Text(
        subtitle,
        style: GoogleFonts.poppins(
          fontSize: 12,
          color: const Color(0xFF6B7280),
        ),
      ),
      value: value,
      onChanged: onChanged,
      activeThumbColor: const Color(0xFF10B981),
    );
  }
}