import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  final _service = AuthService();
  String email = '';
  bool loggedIn = false;
  Map<String, dynamic> profile = {};

  Future<void> load() async {
    final p = await SharedPreferences.getInstance();
    loggedIn = p.getBool('loggedIn') ?? false;
    email = p.getString('email') ?? '';
    profile = jsonDecode(p.getString('profile') ?? '{}');
    notifyListeners();
  }

  String? demoCode; // set only when the real email could not be sent
  Future<OtpSendResult> sendOtp(String e) async {
    email = e;
    final r = await _service.sendOtp(e);
    demoCode = r.sent ? null : r.demoCode;
    notifyListeners();
    return r;
  }
  Future<bool> verifyOtp(String c) => _service.verifyOtp(c);

  Future<void> completeProfile(Map<String, dynamic> data) async {
    profile = data; loggedIn = true;
    final p = await SharedPreferences.getInstance();
    await p.setBool('loggedIn', true);
    await p.setString('email', email);
    await p.setString('profile', jsonEncode(data));
    notifyListeners();
  }

  Future<void> logout() async {
    final p = await SharedPreferences.getInstance();
    await p.clear(); loggedIn = false; notifyListeners();
  }
}
