import 'dart:convert';
import 'dart:async';

import 'package:blood_bridge/config/data/models/massage.dart';
import 'package:flutter/material.dart';

import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:signalr_core/signalr_core.dart';

class ChatService {
  late HubConnection _connection;

  final String apiBaseUrl = "http://testpuplish.runasp.net/api/Donation/chat";
  final String hubUrl = "http://testpuplish.runasp.net/chathub";

  final String currentUserId;

  final StreamController<ChatMessage> _messageController =
      StreamController.broadcast();
  Stream<ChatMessage> get messageStream => _messageController.stream;

  ChatService({required this.currentUserId});

  Future<void> connectToSignalR() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final accessToken = prefs.getString('token');

      _connection = HubConnectionBuilder()
          .withUrl(
            hubUrl,
            HttpConnectionOptions(
              accessTokenFactory: () async => accessToken,
            ),
          )
          .withAutomaticReconnect()
          .build();

      // تسجيل معالج لاستقبال الرسائل
      _connection.on("ReceiveMessage", (args) {
        debugPrint("🔔 SignalR received raw data: $args");

        if (args != null && args.isNotEmpty) {
          try {
            // نحاول معالجة البيانات كمصفوفة أولاً (senderId, message)
            if (args.length >= 2 && args[0] is String && args[1] is String) {
              final senderId = args[0];
              final messageText = args[1];

              final message = ChatMessage(
                messageId: 0,
                content: messageText,
                sentAt: DateTime.now(),
                senderId: senderId,
                senderName: "User $senderId",
              );

              debugPrint("✅ SignalR received (format 1): ${message.sentAt}");
              _messageController.add(message);
            }
            // ثانياً، نحاول معالجة البيانات كمصفوفة تحتوي على كائن واحد
            else if (args.length == 1 && args[0] is Map<String, dynamic>) {
              final data = args[0] as Map<String, dynamic>;
              final message = ChatMessage(
                messageId: data['messageId'] ?? 0,
                content: data['content'] ?? '',
                sentAt: data['sentAt'] != null
                    ? DateTime.parse(data['sentAt'])
                    : DateTime.now(),
                senderId: data['senderId']?.toString() ?? '',
                senderName: data['senderName'] ?? 'Unknown User',
              );

              debugPrint(
                  "✅ SignalR received (format 2): ${message.sentAt.toString()}");
              _messageController.add(message);
            }
            // أخيراً، نحاول معالجة البيانات كأنها كائن واحد (وهو الأرجح من الكود الخلفي)
            else if (args.length == 1) {
              final data = args[0];
              debugPrint("📦 SignalR data type: ${data.runtimeType}");

              final message = ChatMessage(
                messageId: 0,
                content: data.toString(),
                sentAt: DateTime.now(),
                senderId: 'unknown',
                senderName: 'Unknown User',
              );

              debugPrint("✅ SignalR received (format 3): ${message.sentAt}");
              _messageController.add(message);
            }
          } catch (e) {
            debugPrint("❌ Error parsing SignalR message: $e");
            debugPrint("Arguments received: $args");
          }
        }
      });

      // نتصل بالهب
      await _connection.start();
      debugPrint("✅ SignalR connection started successfully");

      // إضافة معالج لإعادة الاتصال
      _connection.onreconnecting((error) {
        debugPrint(
            "🔄 SignalR reconnecting: ${error?.toString() ?? 'Unknown error'}");
      });

      _connection.onreconnected((connectionId) {
        debugPrint("✅ SignalR reconnected with ID: $connectionId");
      });

      _connection.onclose((error) {
        debugPrint(
            "❌ SignalR connection closed: ${error?.toString() ?? 'Normal closure'}");
      });
    } catch (e) {
      debugPrint("❌ Error connecting to SignalR: $e");
    }
  }

  Future<String?> startChat(String requestId) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final accessToken = prefs.getString('token');
      final response = await http.post(
        Uri.parse('http://testpuplish.runasp.net/api/Donation/start-chat'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $accessToken',
        },
        body: jsonEncode({"requestId": requestId}),
      );

      debugPrint("📤 Start chat response: ${response.statusCode}");
      debugPrint("📨 Response body: ${response.body}");

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        // تأكد من أن الاتصال بالهب نشط
        if (_connection.state != HubConnectionState.connected) {
          debugPrint("⚠️ SignalR not connected, trying to connect...");
          await connectToSignalR();
        }

        return data["chatRoomId"].toString();
      } else {
        debugPrint("❌ Failed to start chat: ${response.reasonPhrase}");
        return null;
      }
    } catch (e) {
      debugPrint("❌ Error starting chat: $e");
      return null;
    }
  }

  Future<List<ChatMessage>> getMessages(String chatRoomId) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final accessToken = prefs.getString('token');
      final response = await http.get(
        Uri.parse('$apiBaseUrl/$chatRoomId/messages'),
        headers: {
          'Authorization': 'Bearer $accessToken',
        },
      );

      debugPrint("📥 Get messages response: ${response.statusCode}");

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        return data.map((json) => ChatMessage.fromJson(json)).toList();
      } else {
        debugPrint("❌ Failed to get messages: ${response.reasonPhrase}");
        return [];
      }
    } catch (e) {
      debugPrint("❌ Error getting messages: $e");
      return [];
    }
  }

  Future<bool> sendMessage(String chatRoomId, String messageContent) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final accessToken = prefs.getString('token');

      final response = await http.post(
        Uri.parse('$apiBaseUrl/$chatRoomId/send'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $accessToken',
        },
        body: jsonEncode({"Content": messageContent}),
      );

      debugPrint("📤 Send message response: ${response.statusCode}");
      debugPrint("📨 Response body: ${response.body}");

      if (response.statusCode == 200) {
        // لا نحتاج لاستدعاء SendMessage من هنا لأن الخادم يرسلها بالفعل عبر SignalR
        // بمجرد استقبال طلب الـ API
        debugPrint("✅ Message sent successfully through API");
        return true;
      } else {
        debugPrint("❌ Failed to send message: ${response.reasonPhrase}");
        return false;
      }
    } catch (e) {
      debugPrint("❌ Error sending message: $e");
      return false;
    }
  }

  Future<void> disconnect() async {
    try {
      if (_connection.state != HubConnectionState.disconnected) {
        await _connection.stop();
        debugPrint("✅ SignalR connection closed");
      }
    } catch (e) {
      debugPrint("❌ Error disconnecting from SignalR: $e");
    }
  }
}
