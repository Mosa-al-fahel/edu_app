import 'package:edu_app/core/network/error_handler.dart';
import 'package:edu_app/features/chat_helper/domain/entity/chat_messages_entity.dart';

abstract class ChatRepo {
  Future<ResponseResult<ChatMessagesEntity>> sendPromptToChat(String promptText, String systemInstructions);
  Future<ResponseResult<List<ChatMessagesEntity>>> gitChatHistory();
}
