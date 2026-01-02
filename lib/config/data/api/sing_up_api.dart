import 'dart:convert';
import 'package:blood_bridge/config/data/models/sign_up_model.dart';
import 'package:http/http.dart' as http;

class SingUpApi {
  Future<void> signUp(SignUpModel user) async {
    final url =
        Uri.parse('http://testpuplish.runasp.net/api/Account/NormalRegister');
    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: json.encode(user.toJson()),
    );

    if (response.statusCode != 200) {
      final responseBody = json.decode(response.body);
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
