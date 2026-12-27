import 'package:edu_app/core/network/error_handler.dart';
 import 'package:edu_app/features/chat_helper/data/sources/local/chat_local_data_source.dart';
import 'package:edu_app/features/chat_helper/data/sources/remote/chat_remote_data_source.dart';
import 'package:edu_app/features/chat_helper/domain/entity/chat_messages_entity.dart';
import 'package:edu_app/features/chat_helper/domain/repository/chat_repo.dart';

class ChatRepoImp implements ChatRepo {
  final ChatRemoteDataSource _remoteDataSource;
  final ChatLocalDataSource _localDataSource;
  ChatRepoImp(this._remoteDataSource, this._localDataSource);
  @override
  Future<ResponseResult<ChatMessagesEntity>> sendPromptToChat(
    String promptText,
    String instructions,
  ) async {
    try {
      final String responseAi = await _remoteDataSource.sendPrompt(
        promptText,
        instructions,
      );
      final ChatMessagesEntity modelTexts = ChatMessagesEntity(
        prompt: promptText,
        aiResponse: responseAi,
        date: DateTime.now(),
      );

      return ResponseResult.success(modelTexts);
    } catch (error) {
      return ResponseResult.failure(ErrorHandler.handleError(error));
    }
  }

  @override
  Future<ResponseResult<List<ChatMessagesEntity>>> gitChatHistory() async {
    try {
      final List<ChatMessagesEntity> previousMessages = await _localDataSource
          .getChatHistory();
      return ResponseResult.success(previousMessages);
    } catch (error) {
      return ResponseResult.failure(ErrorHandler.handleError(error));
    }
  }

  @override
  Future<ResponseResult<void>> cacheMessaege(ChatMessagesEntity message) async {
    try {
      final response = await _localDataSource.saveMessage(message);
      return ResponseResult.success(response);
    } catch (error) {
      return ResponseResult.failure(ErrorHandler.handleError(error));
    }
  }
}
