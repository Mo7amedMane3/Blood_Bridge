import 'dart:convert';
import 'package:blood_bridge/config/data/models/user_info_model.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class UserInfoApi {
  Future<UserInfoModel> fetchUserData() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');

    if (token == null) {
      throw Ex('Token not found');
    }

    final response = await http.get(
      Uri.parse('http://testpuplish.runasp.net/api/User/me'),
      headers: {
        'Authorization': 'Bearer $token',
      },
    );
    final Map<String, dynamic> data = json.decode(response.body);
    if (response.statusCode == 200) {
      return UserInfoModel.fromJson(data);
    } else {
      final errorMessage = data['message'] ?? 'Failed to sign up';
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
