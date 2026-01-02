class ChatMessage {
  final int messageId;
  final String content;
  final DateTime sentAt;
  final String senderId;
  final String senderName;
  final String? senderImage;

  ChatMessage({
    required this.messageId,
    required this.content,
    required this.sentAt,
    required this.senderId,
    required this.senderName,
    this.senderImage,
  });

  // 🔁 لتحويل من JSON إلى كائن ChatMessage
  factory ChatMessage.fromJson(Map<String, dynamic> json) {
    return ChatMessage(
      messageId: json['messageId'],
      content: json['content'],
      sentAt: DateTime.parse(json['sentAt']),
      senderId: json['senderId'].toString(),
      senderName: json['senderName'] ?? "Unknown",
      senderImage: json['senderImage'],
    );
  }

  // 🔁 لتحويل من ChatMessage إلى JSON (لو احتجته)
  Map<String, dynamic> toJson() {
    return {
      "messageId": messageId,
      "content": content,
      "sentAt": sentAt.toIso8601String(),
      "senderId": senderId,
      "senderName": senderName,
      "senderImage": senderImage,
    };
  }
}
