import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class HospitalList {
  HospitalList();

  Future<List<String>> getHospitals() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');

    if (token == null) throw Ex('No authentication token found');

    final response = await http.get(
      Uri.parse(
          'http://testpuplish.runasp.net/api/Request/GetHospitalsListBasedOnLocation'),
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
    );

    if (response.statusCode == 200) {
      final List<dynamic> jsonList = json.decode(response.body);
      // Assuming each item in the list is a Map with a 'name' field
      // Adjust the key based on your actual API response structure
      return jsonList
          .map<String>((item) => item['fullName'] as String)
          .toList();
    }

    // Handle unauthorized case
    if (response.statusCode == 401) {
      throw Ex('Authentication failed');
    }

    throw Ex('Failed to load hospitals: ${response.statusCode}');
  }
}

class Ex implements Exception {
  final String message;

  Ex(this.message);

  @override
  String toString() => message;
}
