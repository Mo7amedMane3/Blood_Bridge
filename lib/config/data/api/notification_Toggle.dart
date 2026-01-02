import 'package:http/http.dart' as http;
import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class NotificationToggleApi {
  NotificationToggleApi();

  Future<bool> putNotificationStatus(bool isEnabled) async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');
    final response = await http.put(
      Uri.parse(
          'http://testpuplish.runasp.net/api/Account/update-notification-setting'),
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
      body: jsonEncode(isEnabled),
    );

    if (response.statusCode == 200) {
      final responseData = jsonDecode(response.body);
      return responseData['notificationsEnabled'] as bool;
    }
    throw Exception('Failed to update notification status');
  }
}
