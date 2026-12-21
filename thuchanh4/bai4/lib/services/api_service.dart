import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import '../models/fact_model.dart';

class AuthResult {
  final bool success;
  final String message;
  final String? token;

  const AuthResult({
    required this.success,
    required this.message,
    this.token,
  });
}

class ApiService {
  static const String _factUrl = 'https://catfact.ninja/fact';
  static const String _registerUrl = 'https://reqres.in/api/register';
  static const String _loginUrl = 'https://reqres.in/api/login';
  static const Duration _timeout = Duration(seconds: 12);

  /// Bước 1: Gửi GET lấy dữ liệu ngẫu nhiên và trích xuất trường 'fact'
  static Future<String?> getRandomFact() async {
    try {
      final response =
      await http.get(Uri.parse(_factUrl)).timeout(_timeout);

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body);
        if (decoded is Map<String, dynamic>) {
          final model = FactModel.fromJson(decoded);
          return model.fact;
        }
        throw const FormatException('Dữ liệu JSON không đúng định dạng.');
      }
      throw HttpException('Lỗi máy chủ (HTTP ${response.statusCode}).');
    } on SocketException {
      throw Exception('Không có kết nối mạng Internet.');
    } on TimeoutException {
      throw Exception('Kết nối quá thời gian chờ. Vui lòng thử lại.');
    } on FormatException {
      throw Exception('Lỗi phân tích dữ liệu JSON từ máy chủ.');
    }
  }

  /// Bước 3a: Đăng ký qua POST tới https://reqres.in/api/register
  static Future<AuthResult> registerAPI({
    required String name,
    required String email,
    required String password,
  }) async {
    return _postAuth(
      url: _registerUrl,
      body: {
        'email': email.trim(),
        'password': password,
      },
      fallbackSuccessMsg: 'Đăng ký thành công.',
      fallbackErrorMsg: 'Đăng ký thất bại. Kiểm tra lại email/mật khẩu.',
    );
  }

  /// Bước 3b: Đăng nhập qua POST tới https://reqres.in/api/login
  static Future<AuthResult> loginAPI({
    required String email,
    required String password,
  }) async {
    return _postAuth(
      url: _loginUrl,
      body: {
        'email': email.trim(),
        'password': password,
      },
      fallbackSuccessMsg: 'Đăng nhập thành công.',
      fallbackErrorMsg: 'Email hoặc mật khẩu không chính xác.',
    );
  }

  static Future<AuthResult> _postAuth({
    required String url,
    required Map<String, dynamic> body,
    required String fallbackSuccessMsg,
    required String fallbackErrorMsg,
  }) async {
    try {
      final response = await http
          .post(
        Uri.parse(url),
        headers: const {'Content-Type': 'application/json'},
        body: jsonEncode(body),
      )
          .timeout(_timeout);

      Map<String, dynamic>? jsonData;
      if (response.body.isNotEmpty) {
        final decoded = jsonDecode(response.body);
        if (decoded is Map<String, dynamic>) {
          jsonData = decoded;
        }
      }

      final token = jsonData?['token']?.toString();
      final error = jsonData?['error']?.toString();

      final isSuccess =
          (response.statusCode == 200 || response.statusCode == 201) &&
              error == null;

      if (isSuccess) {
        return AuthResult(
          success: true,
          message: fallbackSuccessMsg,
          token: token,
        );
      }

      return AuthResult(
        success: false,
        message: (error != null && error.isNotEmpty)
            ? error
            : '$fallbackErrorMsg (HTTP ${response.statusCode})',
      );
    } on SocketException {
      return const AuthResult(
        success: false,
        message: 'Không có kết nối mạng Internet.',
      );
    } on TimeoutException {
      return const AuthResult(
        success: false,
        message: 'Yêu cầu hết thời gian chờ. Vui lòng thử lại.',
      );
    } on FormatException {
      return const AuthResult(
        success: false,
        message: 'Phản hồi từ máy chủ không hợp lệ.',
      );
    } catch (_) {
      return const AuthResult(
        success: false,
        message: 'Đã xảy ra lỗi kết nối không xác định.',
      );
    }
  }
}
