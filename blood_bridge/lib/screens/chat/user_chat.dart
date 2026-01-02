import 'dart:async';

import 'package:blood_bridge/components/app_appbar.dart';
import 'package:blood_bridge/components/loading.dart';
import 'package:blood_bridge/config/data/models/blood_requests.dart';
import 'package:blood_bridge/style/app_colors.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:flutter/material.dart';
import 'package:collection/collection.dart';
import 'package:blood_bridge/config/data/api/chatapi.dart';
import 'package:blood_bridge/config/data/models/massage.dart';
import 'package:intl/intl.dart' show DateFormat;

class ChatScreen extends StatefulWidget {
  final String chatRoomId;
  final String name;
  final String id;
  final ChatService chatService;
  final BloodRequestModel? req;

  const ChatScreen(
      {required this.chatRoomId,
      required this.chatService,
      super.key,
      this.req,
      this.name = "",
      this.id = ""});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  late final StreamSubscription<ChatMessage> _messageSub;
  List<ChatMessage> _messages = [];
  bool _isLoading = true;
  bool _localeInitialized = false;

  @override
  void initState() {
    super.initState();

    _initializeLocale();
    _loadMessages();
    _setupMessageSubscription();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppAppbar(
        title: widget.req?.user.fullName ?? widget.name,
        color: AppColors.primary,
        color2: AppColors.white,
      ),
      body: Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.top),
        child: Column(
          children: [
            Directionality(
              textDirection: TextDirection.rtl,
              child: Expanded(
                child: _isLoading
                    ? const Center(child: Loading())
                    : _messages.isEmpty
                        ? const Center(child: Text('No messages'))
                        : CustomScrollView(
                            controller: _scrollController,
                            slivers: _buildMessageGroups(),
                          ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  IconButton(
                      disabledColor: AppColors.gray,
                      onPressed: () {
                        showModalBottomSheet(
                          context: context,
                          builder: (context) {
                            return Container(
                              color: AppColors.white,
                              child: const Center(
                                child: Text("Here will be the code"),
                              ),
                            );
                          },
                        );
                      },
                      icon: const Icon(
                        Icons.done_all_outlined,
                        color: AppColors.primary,
                        size: 33,
                      )),
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                          color: AppColors.gray,
                          borderRadius: BorderRadius.circular(20)),
                      child: Row(
                        children: [
                          Expanded(
                              child: TextField(
                                  textDirection: TextDirection.rtl,
                                  style: const TextStyle(
                                      fontFamily: "cairo",
                                      color: AppColors.black,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 16),
                                  onTap: _scrollToBottom,
                                  onSubmitted: (_) => _sendMessage(),
                                  controller: _messageController,
                                  maxLines: 3,
                                  minLines: 1,
                                  cursorHeight: 15,
                                  decoration: const InputDecoration(
                                      contentPadding: EdgeInsets.symmetric(
                                          horizontal: 12, vertical: 8),
                                      isDense: true,
                                      border: InputBorder.none))),
                        ],
                      ),
                    ),
                  ),
                  IconButton(
                      onPressed: _sendMessage,
                      icon: SvgPicture.asset(
                        "assets/main_svg/send.svg",
                        width: 33,
                      )),
                ],
              ),
            ),
            SafeArea(child: Container(height: 0)),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildMessageGroups() {
    final groupedMessages = _groupMessagesByDate();
    final sortedDates = groupedMessages.keys.toList()
      ..sort((a, b) {
        final aPriority = a == "Today"
            ? 2
            : a == "Yesterday"
                ? 1
                : 0;
        final bPriority = b == "Today"
            ? 2
            : b == "Yesterday"
                ? 1
                : 0;

        if (aPriority != bPriority) {
          return aPriority.compareTo(bPriority);
        }

        return a.compareTo(b);
      });

    List<Widget> slivers = [];

    for (final date in sortedDates) {
      slivers.add(
        SliverToBoxAdapter(
          child: _buildDateSeparator(date),
        ),
      );

      final messagesForDate = groupedMessages[date] ?? [];
      slivers.add(
        SliverList(
          delegate: SliverChildBuilderDelegate(
            (context, index) => _buildMessage(messagesForDate, index),
            childCount: messagesForDate.length,
          ),
        ),
      );
    }

    return slivers;
  }

  Widget _buildMessage(List<ChatMessage> messages, int index) {
    final message = messages[index];
    final isMe = message.senderId == widget.chatService.currentUserId;
    final showTimeSeparator = _shouldShowTimeSeparator(messages, index);

    return Column(
      children: [
        if (showTimeSeparator) _buildTimeSeparator(message.sentAt),
        Align(
          alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
          child: IntrinsicWidth(
            child: Container(
              constraints: BoxConstraints(
                maxWidth: MediaQuery.of(context).size.width * 0.75,
              ),
              margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 12),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: isMe ? AppColors.primary : AppColors.whiteGray,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    message.content,
                    style: TextStyle(
                        fontSize: 14,
                        color: isMe ? AppColors.white : AppColors.black,
                        fontWeight: FontWeight.w500,
                        fontFamily: "Cairo"),
                  ),
                  Align(
                    alignment: Alignment.centerRight,
                    child: Directionality(
                      textDirection: TextDirection.ltr,
                      child: Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Text(
                          _formatDetailedTime(message.sentAt),
                          style: TextStyle(
                            fontSize: 10,
                            color: isMe
                                ? AppColors.white.withAlpha(150)
                                : AppColors.black.withAlpha(150),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Future<void> connect() async {
    await widget.chatService.connectToSignalR();
  }

  // Initialize date locale data
  Future<void> _initializeLocale() async {
    await initializeDateFormatting('en', null);
    setState(() {
      _localeInitialized = true;
    });
  }

  void _setupMessageSubscription() {
    _messageSub = widget.chatService.messageStream.listen((msg) {
      print("📲 Received in screen: ${msg.content}");
      setState(() {
        _messages.add(msg);
        // Ensure messages are sorted by time in ascending order
        _messages.sort((a, b) => a.sentAt.compareTo(b.sentAt));
      });
      _scrollToBottom();
    });
  }

  Future<void> _loadMessages() async {
    setState(() {
      _isLoading = true;
    });

    try {
      final loaded = await widget.chatService.getMessages(widget.chatRoomId);
      setState(() {
        _messages = loaded;
        // Ensure messages are sorted by time in ascending order
        _messages.sort((a, b) => a.sentAt.compareTo(b.sentAt));
        _isLoading = false;
      });
      _scrollToBottom();
    } catch (e) {
      debugPrint("❌ Error loading messages: $e");
      setState(() {
        _isLoading = false;
      });
    }
  }

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 500), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeOut,
        );
      }
    });
  }

  Future<void> _sendMessage() async {
    final text = _messageController.text.trim();
    if (text.isEmpty) return;

    setState(() {
      _messageController.clear();
    });

    final success =
        await widget.chatService.sendMessage(widget.chatRoomId, text);

    if (!success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text('Failed to send message. Please try again.')),
      );
    }
  }

  // Group messages by date
  Map<String, List<ChatMessage>> _groupMessagesByDate() {
    // Use groupListsBy from collection package
    return groupBy<ChatMessage, String>(_messages, (message) {
      return _formatDateForGroup(message.sentAt);
    });
  }

  String _formatDateForGroup(DateTime date) {
    DateTime now = DateTime.now();
    DateTime today = DateTime(now.year, now.month, now.day);
    DateTime yesterday = today.subtract(const Duration(days: 1));
    DateTime messageDate = DateTime(date.year, date.month, date.day);

    if (messageDate == today) {
      return "Today";
    } else if (messageDate == yesterday) {
      return "Yesterday";
    } else {
      if (_localeInitialized) {
        return DateFormat.yMMMMEEEEd('en').format(date);
      } else {
        // Use simple format if locale isn't initialized yet
        return "${date.year}/${date.month}/${date.day}";
      }
    }
  }

  // Check if time separator should be shown between messages
  bool _shouldShowTimeSeparator(List<ChatMessage> messages, int index) {
    if (index == 0) return false;

    final currentMsg = messages[index];
    final previousMsg = messages[index - 1];

    // If time difference is more than one5 minutes, show time separator
    return currentMsg.sentAt.difference(previousMsg.sentAt).inMinutes > 5;
  }

  Widget _buildTimeSeparator(DateTime time) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Center(
        child: Container(
          margin: const EdgeInsets.symmetric(vertical: 8),
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
          decoration: BoxDecoration(
            color: AppColors.whiteGray,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            _formatDetailedTime(time),
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.primary,
            ),
          ),
        ),
      ),
    );
  }

  String _formatDetailedTime(DateTime time) {
    if (_localeInitialized) {
      return DateFormat('h:mm a', 'en').format(time);
    } else {
      return "${time.hour}:${time.minute.toString().padLeft(2, '0')}";
    }
  }

  Widget _buildDateSeparator(String date) {
    return Center(
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 16),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
        decoration: BoxDecoration(
          color: AppColors.whiteGray,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 2,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        child: Text(
          date,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.bold,
            color: AppColors.primary,
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _messageSub.cancel();
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }
}
