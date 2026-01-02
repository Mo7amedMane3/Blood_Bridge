import 'dart:convert';

import 'package:http/http.dart' as http;

class Resetpassword {
  Future<void> send(
      String email, String password, String conforimPassword) async {
    final url =
        Uri.parse("http://testpuplish.runasp.net/api/Account/ResetPassword");
    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: json.encode({
        "newPassword": password,
        "confirmPassword": conforimPassword,
        "email": email
      }),
    );

    if (response.statusCode != 200) {
      final responseBody = json.decode(response.body);
      final errorMessage =
          responseBody['message'] ?? 'Failed to change password';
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
