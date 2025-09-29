import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/user_session.dart';

class EditProfilePage extends StatefulWidget {
  const EditProfilePage({super.key});

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  late final TextEditingController nameC;
  late final TextEditingController emailC;
  late final TextEditingController phoneC;
  late final TextEditingController birthC;

  @override
  void initState() {
    super.initState();
    final u = UserSession.instance.current;
    nameC = TextEditingController(text: u?.name ?? '');
    emailC = TextEditingController(text: u?.email ?? '');
    phoneC = TextEditingController(text: u?.phone ?? '');

    final dob = u?.dob ?? '';
    if (dob.isNotEmpty && dob.contains('-')) {
      final parts = dob.split('-');
      if (parts.length == 3) {
        birthC = TextEditingController(text: '${parts[2]}/${parts[1]}/${parts[0]}');
      } else {
        birthC = TextEditingController(text: dob);
      }
    } else {
      birthC = TextEditingController(text: dob);
    }
  }

  @override
  void dispose() {
    nameC.dispose();
    emailC.dispose();
    phoneC.dispose();
    birthC.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final session = UserSession.instance;
    final oldUser = session.current;
    if (oldUser == null) return;

    final newName = nameC.text.trim();
    final newEmail = emailC.text.trim();
    final newPhone = phoneC.text.trim();
    final newDob = birthC.text.trim();

    if (newName.isEmpty || newEmail.isEmpty) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Nama dan Email wajib diisi'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    await session.register(
      name: newName,
      email: newEmail,
      password: oldUser.password,
      phone: newPhone,
      dob: newDob,
    );

    await session.login(email: newEmail, password: oldUser.password);

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Data profil berhasil diperbarui.')),
    );
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    const cardWhite = Colors.white;
    const hint = Color(0xFFB9B9B9);
    const label = Color(0xFF9C9C9C);
    const underline = Color(0xFFE2E2E2);

    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F6),
      appBar: AppBar(
        title: Text(
          'Edit Profil',
          style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: const Color(0xFF0F172A),
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 18),
          onPressed: () => Navigator.of(context).pop(),
          color: const Color(0xFF0F172A),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          children: [
            const SizedBox(height: 60),
            Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.topCenter,
              children: [
                Container(
                  padding: const EdgeInsets.fromLTRB(24, 80, 24, 28),
                  decoration: BoxDecoration(
                    color: cardWhite,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 20,
                        offset: const Offset(0, 5),
                      )
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _Label('Nama', color: label),
                      _UnderlineField(
                        controller: nameC,
                        hintText: 'Enter Your Name',
                        underlineColor: underline,
                        hintColor: hint,
                      ),
                      const SizedBox(height: 18),
                      _Label('Email', color: label),
                      _UnderlineField(
                        controller: emailC,
                        hintText: 'Enter Your Email',
                        keyboardType: TextInputType.emailAddress,
                        underlineColor: underline,
                        hintColor: hint,
                      ),
                      const SizedBox(height: 18),
                      _Label('No. Telepon', color: label),
                      _UnderlineField(
                        controller: phoneC,
                        hintText: '08xxxxxxxxxx',
                        keyboardType: TextInputType.phone,
                        underlineColor: underline,
                        hintColor: hint,
                      ),
                      const SizedBox(height: 18),
                      _Label('Tanggal Lahir', color: label),
                      _UnderlineField(
                        controller: birthC,
                        hintText: 'DD/MM/YYYY',
                        readOnly: true,
                        onTap: () async {
                          final now = DateTime.now();
                          final first = DateTime(now.year - 70, 1, 1);
                          final last = DateTime(now.year - 10, 12, 31);
                          DateTime initial;
                          try {
                            final parts = birthC.text.split('/');
                            if (parts.length == 3) {
                              initial = DateTime(int.parse(parts[2]),
                                  int.parse(parts[1]), int.parse(parts[0]));
                            } else {
                              initial = DateTime(now.year - 18, now.month, now.day);
                            }
                          } catch (e) {
                            initial = DateTime(now.year - 18, now.month, now.day);
                          }
                          final picked = await showDatePicker(
                            context: context,
                            initialDate: initial,
                            firstDate: first,
                            lastDate: last,
                          );
                          if (picked != null) {
                            birthC.text =
                                '${picked.day.toString().padLeft(2, '0')}/${picked.month.toString().padLeft(2, '0')}/${picked.year}';
                          }
                        },
                        underlineColor: underline,
                        hintColor: hint,
                      ),
                      const SizedBox(height: 28),
                      SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: FilledButton(
                          style: FilledButton.styleFrom(
                              backgroundColor: const Color(0xFF10B981),
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                              elevation: 4,
                              shadowColor: Colors.black.withOpacity(0.2)),
                          onPressed: _save,
                          child: const Text('Simpan Perubahan'),
                        ),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  top: -50,
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      CircleAvatar(
                        radius: 50,
                        backgroundColor: const Color(0xFFD9D9D9),
                        child: CircleAvatar(
                          radius: 46,
                          backgroundColor: Colors.white,
                          child: Icon(Icons.person, size: 60, color: Colors.grey.shade300),
                        ),
                      ),
                      Positioned(
                        right: 0,
                        bottom: 0,
                        child: Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            color: const Color(0xFF2ECC71),
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 3),
                          ),
                          child: const Icon(Icons.edit, size: 16, color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}

class _Label extends StatelessWidget {
  final String text;
  final Color color;
  const _Label(this.text, {required this.color});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        text,
        style: GoogleFonts.poppins(
          fontSize: 12.5,
          fontWeight: FontWeight.w500,
          color: color,
        ),
      ),
    );
  }
}

class _UnderlineField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final Color underlineColor;
  final Color hintColor;
  final bool readOnly;
  final TextInputType? keyboardType;
  final VoidCallback? onTap;

  const _UnderlineField({
    required this.controller,
    required this.hintText,
    required this.underlineColor,
    required this.hintColor,
    this.readOnly = false,
    this.keyboardType,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    const textColor = Colors.black87;

    return TextField(
      controller: controller,
      readOnly: readOnly,
      onTap: onTap,
      keyboardType: keyboardType,
      style: GoogleFonts.poppins(fontSize: 13.5, color: textColor),
      decoration: InputDecoration(
        isDense: true,
        hintText: hintText,
        hintStyle: GoogleFonts.poppins(fontSize: 13.5, color: hintColor),
        contentPadding: const EdgeInsets.symmetric(vertical: 10),
        enabledBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: underlineColor),
        ),
        focusedBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: Theme.of(context).primaryColor, width: 1.5),
        ),
      ),
    );
  }
}
