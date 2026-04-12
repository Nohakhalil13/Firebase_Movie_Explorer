import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  final Dio _dio = Dio(); // Separate Dio for login as it's a different URL

  Future<bool> login(String username, String password) async {
    try {
      final response = await _dio.post(
        'https://dummyjson.com/auth/login',
        data: {'username': username, 'password': password},
      );

      if (response.statusCode == 200) {
        String token = response.data['token'];
        
        // Save token locally
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('auth_token', token);
        
        return true;
      }
      return false;
    } catch (e) {
      print("Login Error: $e");
      return false;
    }
  }
}