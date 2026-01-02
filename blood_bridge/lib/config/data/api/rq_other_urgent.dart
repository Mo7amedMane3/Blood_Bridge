import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class RqOtherUrgent {
  Future<void> createDonation(Map<String, dynamic> data) async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');

    if (token == null) {
      throw Exception('Authentication token not found');
    }

    final response = await http.post(
      Uri.parse(
          'http://testpuplish.runasp.net/api/EmergencyRequest/create-emergency-for-others'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: json.encode(data),
    );

    if (response.statusCode != 200) {
      final errorData = json.decode(response.body);
      print(response.body);
      throw Ex(errorData['message'] ?? 'Failed to create donation');
    }
  }
}

class Ex implements Exception {
  final String message;

  Ex(this.message);

  @override
  String toString() => message;
}
