import 'package:blood_bridge/components/app_appbar.dart';
import 'package:blood_bridge/components/chatbot.dart';
import 'package:blood_bridge/components/custom_dialog.dart';
import 'package:blood_bridge/components/loading.dart';
import 'package:blood_bridge/config/data/api/chatapi.dart';
import 'package:blood_bridge/config/data/cubit/getchat/chat_cubit.dart';
import 'package:blood_bridge/config/data/cubit/user_info/userinfo_cubit.dart';
import 'package:blood_bridge/screens/chat/user_chat.dart';
import 'package:blood_bridge/style/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart' show DateFormat;

class Chat extends StatefulWidget {
  const Chat({super.key});

  @override
  State<Chat> createState() => _ChatState();
}

class _ChatState extends State<Chat> {
  @override
  void initState() {
    ChatCubit.get(context).fetchChats();
    super.initState();
  }

  String formatMessageTime(DateTime messageTime) {
    final now = DateTime.now().toLocal();
    final messageDate = messageTime.toLocal();
    final today = DateTime(now.year, now.month, now.day);
    final messageDay =
        DateTime(messageDate.year, messageDate.month, messageDate.day);
    final difference = today.difference(messageDay).inDays;

    if (difference == 0) {
      return DateFormat('h:mm a').format(messageDate);
    } else if (difference == 1) {
      return 'Yesterday';
    } else if (difference <= 6) {
      return DateFormat('EEEE')
          .format(messageDate); // Shows day name (e.g., "Monday")
    } else {
      return DateFormat('MMM d, y').format(messageDate); // Shows "Apr 1, 2024"
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = UserinfoCubit.get(context).user!;
    ChatService chatService =
        ChatService(currentUserId: user.userID.toString());
    return Scaffold(
        extendBody: true,
        appBar: const AppAppbar(title: "Chat"),
        floatingActionButton: const Chatbotbutton(),
        bottomNavigationBar: const SizedBox(
          height: 94,
        ),
        body: BlocConsumer<ChatCubit, ChatState>(
          listener: (context, state) {
            if (state is ChatError) {
              showDialog(
                context: context,
                builder: (context) {
                  return CustomDialogCustom(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      text: state.error);
                },
              );
            }
          },
          builder: (context, state) {
            if (state is ChatLoading) {
              return Container(
                  width: MediaQuery.of(context).size.width,
                  height: MediaQuery.of(context).size.height,
                  color: AppColors.white,
                  child: const Center(child: Loading()));
            }
            if (state is ChatLoaded && state.chats.isNotEmpty) {
              return Padding(
                padding: EdgeInsets.only(
                    bottom: MediaQuery.of(context).viewInsets.top),
                child: Column(
                  children: [
                    const SizedBox(
                      height: 30,
                    ),
                    Expanded(
                        child: ListView.builder(
                      itemCount: state.chats.length,
                      itemBuilder: (context, index) {
                        final chat = state.chats[index];
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          child: Card(
                            margin: EdgeInsets.all(10),
                            color: AppColors.whiteGray,
                            child: ListTile(
                              onTap: () async {
                                await chatService.disconnect();
                                await chatService.connectToSignalR();
                                Navigator.push((context), MaterialPageRoute(
                                  builder: (context) {
                                    return ChatScreen(
                                      id: chat.otherUserId.toString(),
                                      name: chat.otherUserName,
                                      chatRoomId: chat.chatRoomId.toString(),
                                      chatService: chatService,
                                    );
                                  },
                                )).then(
                                  (_) => ChatCubit.get(context).fetchChats(),
                                );
                              },
                              leading: SizedBox(
                                height: 50,
                                width: 50,
                                child: CircleAvatar(
                                  child: chat.gender != "Female"
                                      ? Image.asset(
                                          "assets/main_svg/userimagemale.png",
                                          scale: 0.7,
                                        )
                                      : Image.asset(
                                          "assets/main_svg/userimg.png",
                                          scale: 0.7,
                                        ),
                                ),
                              ),
                              title: Text(
                                chat.otherUserName,
                                style: const TextStyle(
                                    color: AppColors.black,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 14),
                              ),
                              subtitle: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    chat.lastMessage,
                                    textDirection: TextDirection.rtl,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                        color: AppColors.black,
                                        fontSize: 13,
                                        fontWeight: FontWeight.w300,
                                        fontFamily: "Cairo"),
                                  ),
                                ],
                              ),
                              trailing: Text(
                                formatMessageTime(chat.lastMessageTime),
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ),
                          ),
                        );
                      },
                    ))
                  ],
                ),
              );
            }
            if (state is ChatLoaded && state.chats.isEmpty) {
              return Center(
                child: Column(
                  children: [
                    const SizedBox(
                      height: 159,
                    ),
                    SizedBox(
                        height: 200,
                        width: 230,
                        child: Image.asset("assets/main_svg/nochat.png")),
                    const SizedBox(
                      height: 48,
                    ),
                    const SizedBox(
                      width: 178,
                      child: Text(
                        textAlign: TextAlign.center,
                        " No chats yet! Start chatting now",
                        style: TextStyle(
                            color: AppColors.black,
                            fontWeight: FontWeight.w500,
                            fontSize: 20),
                      ),
                    ),
                  ],
                ),
              );
            }
            return const SizedBox();
          },
        ));
  }
}
