// blood_request_api.dart
import 'dart:convert';
import 'package:blood_bridge/config/data/models/blood_requests.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class BloodRequestApi {
  Future<List<BloodRequestModel>> getBloodRequests() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');

    if (token == null) {
      throw Exception('Authentication token not found');
    }

    final response = await http.get(
      Uri.parse(
          'http://testpuplish.runasp.net/api/Request/GetSmartRankedRequests'),
      headers: {
        'Authorization': 'Bearer $token',
      },
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);
      return data.map((json) => BloodRequestModel.fromJson(json)).toList();
    } else {
      throw Ex('Failed to load blood requests');
    }
  }

  Future<bool> deleteBloodRequest(int requestId) async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');

    if (token == null) {
      throw Ex('Authentication token not found');
    }

    try {
      final response = await http.delete(
        Uri.parse(
            'http://testpuplish.runasp.net/api/Request/SoftDeleteRequest/$requestId'),
        headers: {
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        return true;
      } else {
        final errorData = json.decode(response.body);
        throw Ex(errorData['message'] ?? 'Failed to delete request');
      }
    } on http.ClientException catch (e) {
      throw Ex('Connection error: ${e.message}');
    } on FormatException {
      throw Ex('Invalid server response format');
    } catch (e) {
      throw Ex('Unexpected error: $e');
    }
  }
}

class Ex implements Exception {
  final String message;

  Ex(this.message);

  @override
  String toString() => message;
}
