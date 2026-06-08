import 'dart:convert';
import "package:http/http.dart" as http;

const baseUrl = 'http://192.168.1.34:8082/api/Auth/';

class AuthServices {
  Future<String> login(String username, String password) async {
    try {
      final response = await http.post(
        Uri.parse('${baseUrl}login'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'username': username,
          'password': password,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['accessToken'];
      } else {
        final error = jsonDecode(response.body);
        throw Exception(error['message'] ?? 'Login failed (${response.statusCode})');
      }
    } catch (e) {
      print(e.toString());
      throw Exception('Network error: $e');
    }
  }
}
