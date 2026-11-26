import 'dart:convert';
import 'dart:math';
import 'package:http/http.dart' as http;
import '../../core/constants/email_config.dart';

class OtpSendResult {
  final bool sent;          // true = real email was sent
  final String? demoCode;   // only set when email is not configured / failed
  final String? error;
  OtpSendResult({required this.sent, this.demoCode, this.error});
}

class AuthService {
  String? _otp;
  DateTime? _expiry;

  /// Generates a 4 digit OTP and emails it through EmailJS.
  Future<OtpSendResult> sendOtp(String email) async {
    _otp = (1000 + Random.secure().nextInt(9000)).toString();
    _expiry = DateTime.now().add(const Duration(seconds: 120));

    if (!EmailConfig.isConfigured) {
      return OtpSendResult(sent: false, demoCode: _otp, error: 'Email service not configured');
    }
    try {
      final res = await http
          .post(
            Uri.parse('https://api.emailjs.com/api/v1.0/email/send'),
            headers: {'Content-Type': 'application/json', 'origin': 'http://localhost'},
            body: jsonEncode({
              'service_id': EmailConfig.serviceId,
              'template_id': EmailConfig.templateId,
              'user_id': EmailConfig.publicKey,
              'template_params': {'to_email': email, 'otp_code': _otp, 'app_name': 'CraftyBay'},
            }),
          )
          .timeout(const Duration(seconds: 20));
      if (res.statusCode == 200) return OtpSendResult(sent: true);
      return OtpSendResult(sent: false, demoCode: _otp, error: 'Email failed (${res.statusCode}): ${res.body}');
    } catch (e) {
      return OtpSendResult(sent: false, demoCode: _otp, error: 'Email failed: $e');
    }
  }

  Future<bool> verifyOtp(String code) async {
    if (_otp == null || _expiry == null || DateTime.now().isAfter(_expiry!)) return false;
    return code == _otp;
  }
}
