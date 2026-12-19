import 'package:edu_app/core/network/error_handler.dart';
import 'package:edu_app/features/chat_helper/domain/entity/chat_messages_entity.dart';
import 'package:edu_app/features/chat_helper/domain/repository/chat_repo.dart';

class SendPromptForHelpUseCase {
  final ChatRepo _chatRepo;
  SendPromptForHelpUseCase(this._chatRepo);
  Future<ResponseResult<ChatMessagesEntity>> sendPeomptForHelp(
    String promptText,
    String systemInstructions,
  ) async => await _chatRepo.sendPromptToChat(promptText, systemInstructions);
}
