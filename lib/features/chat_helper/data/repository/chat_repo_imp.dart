import 'package:edu_app/core/network/error_handler.dart';
import 'package:edu_app/core/services/gemini/gemini_ai.dart';
import 'package:edu_app/core/services/hive/hive_services.dart';
import 'package:edu_app/features/chat_helper/domain/entity/chat_messages_entity.dart';
import 'package:edu_app/features/chat_helper/domain/repository/chat_repo.dart';

class ChatRepoImp implements ChatRepo {
  final boxName = 'chatHistoryA';
  final GeminiAi _aiModel;
  final HiveServices<ChatMessagesEntity> _hiveServices;
  ChatRepoImp(this._aiModel, this._hiveServices);
  @override
  Future<ResponseResult<ChatMessagesEntity>> sendPromptToChat(
    String promptText,
    String systemInstructions,
  ) async {
    try {
      final responseAi = await _aiModel.generateTextResponse(
        promptText: promptText,
        systemInstructions: systemInstructions,
      );
      final modelTexts = ChatMessagesEntity(
      prompt:   promptText,
      aiResponse:   responseAi,
       date:  DateTime.now(),
      );

      if (modelTexts.aiResponse!.isNotEmpty) {
        await _hiveServices.storeElement(boxName, modelTexts);
      }
      return ResponseResult.success(modelTexts);
    } catch (error) {
      return ResponseResult.failure(ErrorHandler.handleError(error));
    }
  }

  @override
  Future<ResponseResult<List<ChatMessagesEntity>>> gitChatHistory() async {
    try {
      final List<ChatMessagesEntity> previousMessages = await _hiveServices.getElements(
        boxName,
      );
      return ResponseResult.success(previousMessages);
    } catch (error) {
      return ResponseResult.failure(ErrorHandler.handleError(error));
    }
  }
}
