import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import 'fact.dart';

class ApiException implements Exception {
  const ApiException(this.message);
  final String message;
  @override
  String toString() => message;
}

Future<String?> getRandomFact() async {
  final url = Uri.parse('https://catfact.ninja/fact');

  try {
    final response = await http.get(url).timeout(const Duration(seconds: 15));
    if (response.statusCode != 200) {
      throw ApiException('Không thể lấy dữ liệu (HTTP ${response.statusCode})');
    }
    final data = jsonDecode(response.body);
    if (data is! Map<String, dynamic>) throw const FormatException();
    return Fact.fromJson(data).fact;
  } on TimeoutException {
    throw const ApiException('Hết thời gian chờ. Hãy nhấn Refresh để thử lại.');
  } on FormatException {
    throw const ApiException('Dữ liệu Cat Fact không hợp lệ.');
  } on http.ClientException {
    throw const ApiException('Hãy kiểm tra kết nối mạng rồi nhấn Refresh.');
  }
}

Future<String?> loginAPI(String email, String password) {
  final url = Uri.parse('https://reqres.in/api/login');
  return postAPI(url, email, password);
}

Future<String?> registerAPI(String email, String password) {
  final url = Uri.parse('https://reqres.in/api/register');
  return postAPI(url, email, password);
}

Future<String?> postAPI(Uri url, String email, String password) async {
  try {
    final response = await http
        .post(
          url,
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode({'email': email, 'password': password}),
        )
        .timeout(const Duration(seconds: 15));
    if (response.statusCode >= 500 || response.statusCode == 429) {
      return 'ReqRes đang bận (HTTP ${response.statusCode}). Hãy thử lại sau.';
    }
    final data = jsonDecode(response.body);
    if (data is Map) {
      final token = data['token'];
      if (response.statusCode >= 200 &&
          response.statusCode < 300 &&
          token is String &&
          token.isNotEmpty)
        return null;
      if (data['error'] != null) return data['error'].toString();
    }
    return 'Phản hồi không hợp lệ (HTTP ${response.statusCode})';
  } on TimeoutException {
    return 'Hết thời gian chờ ReqRes. Hãy thử lại.';
  } on FormatException {
    return 'Máy chủ không trả về JSON hợp lệ.';
  } catch (_) {
    return 'Không thể kết nối đến ReqRes.';
  }
}
