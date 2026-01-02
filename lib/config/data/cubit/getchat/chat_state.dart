part of 'chat_cubit.dart';

// chat_state.dart
abstract class ChatState {}

class ChatInitial extends ChatState {}

class ChatLoading extends ChatState {}

class ChatLoaded extends ChatState {
  final List<Chats> chats;
  ChatLoaded(this.chats);
}

class ChatError extends ChatState {
  final String error;
  ChatError(this.error);
}
