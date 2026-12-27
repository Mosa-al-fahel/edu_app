import 'package:edu_app/core/network/error_handler.dart';
import 'package:edu_app/features/chat_helper/domain/entity/chat_messages_entity.dart';
import 'package:edu_app/features/chat_helper/domain/repository/chat_repo.dart';

class SendPromptForHelpUseCase {
  final ChatRepo _chatRepo;
  SendPromptForHelpUseCase(this._chatRepo);
  Future<ResponseResult<ChatMessagesEntity>> sendPeomptForHelp(
    String promptText,
    String systemInstructions,
  ) async {
    final response = await _chatRepo.sendPromptToChat(
      promptText,
      systemInstructions,
    );
    final messageEntity = ChatMessagesEntity(
      prompt: promptText,
      date: DateTime.now(),
    );
    switch (response) {
      case SuccessResult(data: var aiResponse):
        if (aiResponse.aiResponse != null) {
          await _chatRepo.cacheMessaege(aiResponse);
        }
      case FailureResult(errorMessage: var error):
        messageEntity.copyWith(error);
        await _chatRepo.cacheMessaege(messageEntity);
        break;
    }
    return response;
  }
}
