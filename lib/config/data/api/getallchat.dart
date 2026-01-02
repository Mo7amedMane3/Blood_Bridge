// chat_repository.dart
import 'dart:convert';
import 'package:blood_bridge/config/data/models/chats.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class ChatRepository {
  ChatRepository();

  Future<List<Chats>> getChats() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');

    if (token == null) throw Ex('No authentication token found');

    final response = await http.get(
      Uri.parse('http://testpuplish.runasp.net/api/Donation/chat/my-Chats'),
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
    );

    if (response.statusCode == 200) {
      final List<dynamic> jsonList = json.decode(response.body);
      return jsonList.map((json) => Chats.fromJson(json)).toList();
    }

    throw Ex('Failed to load chats: ${response.statusCode}');
  }
}

class Ex implements Exception {
  final String message;

  Ex(this.message);

  @override
  String toString() => message;
}
