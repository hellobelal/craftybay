import 'dart:convert';
import 'package:http/http.dart' as http;
import '../constants/api_constants.dart';

class ApiClient {
  static Future<dynamic> get(String path) async {
    final res = await http.get(Uri.parse('${ApiConstants.baseUrl}$path')).timeout(const Duration(seconds: 20));
    if (res.statusCode != 200) throw Exception('Server error ${res.statusCode}');
    return jsonDecode(res.body);
  }
}
