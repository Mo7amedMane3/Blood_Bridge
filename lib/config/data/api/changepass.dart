import 'dart:convert';
import 'package:blood_bridge/config/data/models/changepass_model.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class ChangePasswordService {
  Future<void> changePassword(ChangePasswordModel model) async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');

    if (token == null) throw Ex('Authentication required');

    final response = await http.put(
      Uri.parse("http://testpuplish.runasp.net/api/Account/change-password"),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode(model.toJson()),
    );

    if (response.statusCode != 200) {
      final error = jsonDecode(response.body);
      throw Ex(error['message'] ?? 'Password change failed');
    }
  }
}

class Ex implements Exception {
  final String message;

  Ex(this.message);

  @override
  String toString() => message;
}
