// chat_room_model.dart
class Chats {
  final int chatRoomId;
  final int otherUserId;
  final String otherUserName;
  final String? otherUserImage;
  final String lastMessage;
  final String gender;
  final DateTime lastMessageTime;

  Chats({
    required this.chatRoomId,
    required this.otherUserId,
    required this.otherUserName,
    required this.otherUserImage,
    required this.lastMessage,
    required this.gender,
    required this.lastMessageTime,
  });

  factory Chats.fromJson(Map<String, dynamic> json) {
    return Chats(
      chatRoomId: json['chatRoomId'] as int,
      otherUserId: json['otherUserId'] as int,
      otherUserName: json['otherUserName'] as String,
      gender: json['otherUserGender'] as String,
      otherUserImage: json['otherUserImage'] as String?,
      lastMessage: json['lastMessage'] as String,
      lastMessageTime: DateTime.parse(json['lastMessageTime'] as String),
    );
  }
}
