import 'package:edu_app/core/network/error_handler.dart';
import 'package:edu_app/features/chat_helper/domain/entity/chat_messages_entity.dart';
import 'package:edu_app/features/chat_helper/domain/repository/chat_repo.dart';

class GetChatHistoryUsecase {
  final ChatRepo _chatRepo;
  GetChatHistoryUsecase(this._chatRepo);
  Future<ResponseResult<List<ChatMessagesEntity>>> call() async =>
      await _chatRepo.gitChatHistory();
}
