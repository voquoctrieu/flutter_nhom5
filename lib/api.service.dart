import 'dart:convert';
import 'package:http/http.dart' as http;
import 'user_model.dart';

class ApiService {
  static Future<User?> login(String username, String password) async {
      final loginUrl = Uri.parse('https://dummyjson.com/auth/login');
    final meUrl = Uri.parse('https://dummyjson.com/auth/me');
    print("Đang đăng nhập...");

    try {
      // 1) Đăng nhập để lấy token + id
      final loginResponse = await http.post(
        loginUrl,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'username': username,
          'password': password,
          'expiresInMins': 30, // optional như trên Postman
        }),
      );

      if (loginResponse.statusCode != 200) {
        print('Lỗi đăng nhập: ${loginResponse.body}');
        return null;
      }

      final Map<String, dynamic> loginData = jsonDecode(loginResponse.body) as Map<String, dynamic>;
      final token = loginData['accessToken'] ?? loginData['token'];
      print("Token nhận được: $token");

      // 2) Gọi /auth/me bằng Bearer token để lấy đầy đủ profile (maidenName, phone, birthDate, address...)
      final profileResponse = await http.get(
        meUrl,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (profileResponse.statusCode != 200) {
        print('Không lấy được profile, dùng tạm dữ liệu đăng nhập');
        return User.fromJson(loginData);
      }

      final Map<String, dynamic> profileData = jsonDecode(profileResponse.body) as Map<String, dynamic>;

      // Gộp profile với token để User.fromJson có đủ token
      final Map<String, dynamic> merged = {
        ...profileData,
        'accessToken': token,
        'token': loginData['token'],
      };

      return User.fromJson(merged);
    } catch (e) {
      print('Lỗi kết nối: $e');
      return null;
    }
  }
}