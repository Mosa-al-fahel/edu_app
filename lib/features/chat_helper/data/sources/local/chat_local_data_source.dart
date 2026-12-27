import 'package:edu_app/core/services/hive/hive_services.dart';
import 'package:edu_app/features/chat_helper/domain/entity/chat_messages_entity.dart';

class ChatLocalDataSource {
  final boxName = 'chatHistoryA';
  final HiveServices<ChatMessagesEntity> _hiveService;
  ChatLocalDataSource(this._hiveService);
  Future<List<ChatMessagesEntity>> getChatHistory() async {
    return await _hiveService.getElements(boxName);
  }
   Future<void> saveMessage(ChatMessagesEntity message) async {
     await _hiveService.storeElement(boxName,message);
  }
}
