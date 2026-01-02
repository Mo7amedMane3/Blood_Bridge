import 'dart:convert';

import 'package:http/http.dart' as http;

class VerificationCodeApi {
  Future<void> send(String email, String code) async {
    final url =
        Uri.parse("http://testpuplish.runasp.net/api/Account/VerifyResetCode");
    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: json.encode({"verificationCode": code, "email": email}),
    );

    if (response.statusCode != 200) {
      final responseBody = json.decode(response.body);
      final errorMessage =
          responseBody['message'] ?? 'Failed to verifiy verification code';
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
