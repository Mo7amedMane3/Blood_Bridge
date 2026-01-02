import 'dart:convert';
import 'package:http/http.dart' as http;

class SignInApi {
  Future<String> login(String email, String password) async {
    final url = Uri.parse('http://testpuplish.runasp.net/api/Account/login');
    final response = await http.post(
      url,
      body: jsonEncode({
        'email': email,
        'password': password,
      }),
      headers: {'Content-Type': 'application/json'},
    );
    final responseBody = jsonDecode(response.body);
    if (response.statusCode == 200) {
      return responseBody['token'];
    } else {
      final errorMessage = responseBody['message'] ?? 'Failed to sign up';
      throw Ex(errorMessage.toString());
    }
  }
}

class Ex implements Exception {
  final String message;

  Ex(this.message);

  @override
  String toString() => message;
}
