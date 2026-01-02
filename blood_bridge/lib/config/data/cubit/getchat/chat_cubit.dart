import 'package:blood_bridge/config/data/api/getallchat.dart';
import 'package:blood_bridge/config/data/models/chats.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'chat_state.dart';

class ChatCubit extends Cubit<ChatState> {
  final ChatRepository repository = ChatRepository();
  static ChatCubit get(context) => BlocProvider.of(context);
  ChatCubit() : super(ChatInitial());

  Future<void> fetchChats() async {
    emit(ChatLoading());
    try {
      final chats = await repository.getChats();
      emit(ChatLoaded(chats));
    } catch (e) {
      emit(ChatError(e.toString()));
    }
  }
}
