import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Struktur data user yang sederhana
class _User {
  final String name;
  final String email;
  final String password; // plain untuk demo
  final String? phone;
  final String? dob;

  const _User({
    required this.name,
    required this.email,
    required this.password,
    this.phone,
    this.dob,
  });

  Map<String, String> toMap() =>
      {'name': name, 'email': email, 'password': password, 'phone': phone ?? '', 'dob': dob ?? ''};

  factory _User.fromMap(Map<String, dynamic> m) => _User(
        name: m['name'] as String,
        email: m['email'] as String,
        password: m['password'] as String,
        phone: m['phone'] as String?,
        dob: m['dob'] as String?,
      );
}

/// Service kecil untuk:
/// - Menyimpan daftar akun hasil register (persisten)
/// - Login / simpan current user
/// - Memberi nama user ke UI (Dashboard) via getter & ValueNotifier
class UserSession {
  UserSession._();
  static final UserSession instance = UserSession._();

  static const _kUsers = 'users_json_map';  // map email -> user json
  static const _kCurrent = 'current_email'; // email yang sedang login

  final ValueNotifier<String?> displayName = ValueNotifier<String?>(null);

  String? _currentEmail;
  Map<String, _User> _users = {};

  /// ======== GETTERS publik yang dipakai UI ========
  _User? get current =>
      _currentEmail == null ? null : _users[_currentEmail!];

  String? get name => current?.name;
  String? get email => current?.email;
  String? get phone => current?.phone;
  String? get dob => current?.dob;
  bool get isLoggedIn => current != null;

  /// Panggil sekali di app start (lihat main.dart)
  Future<void> load() async {
    final sp = await SharedPreferences.getInstance();
    _currentEmail = sp.getString(_kCurrent);

    final raw = sp.getString(_kUsers);
    if (raw != null && raw.isNotEmpty) {
      final Map<String, dynamic> decoded =
          jsonDecode(raw) as Map<String, dynamic>;
      _users = decoded.map(
        (k, v) => MapEntry(k, _User.fromMap(v as Map<String, dynamic>)),
      );
    }

    displayName.value = current?.name;
  }

  /// REGISTER: tambahkan akun baru (overwrite jika email sama)
  Future<void> register({
    required String name,
    required String email,
    required String password,
    String? phone,
    String? dob,
  }) async {
    final sp = await SharedPreferences.getInstance();
    _users[email] = _User(name: name, email: email, password: password, phone: phone, dob: dob);
    await sp.setString(
      _kUsers,
      jsonEncode(_users.map((k, v) => MapEntry(k, v.toMap()))),
    );
  }

  /// LOGIN: cek email & password, set current
  Future<bool> login({
    required String email,
    required String password,
  }) async {
    final u = _users[email];
    if (u == null || u.password != password) return false;

    final sp = await SharedPreferences.getInstance();
    _currentEmail = email;
    await sp.setString(_kCurrent, email);
    displayName.value = u.name;
    return true;
  }

  /// LOGOUT
  Future<void> logout() async {
    final sp = await SharedPreferences.getInstance();
    _currentEmail = null;
    await sp.remove(_kCurrent);
    displayName.value = null;
  }
}
