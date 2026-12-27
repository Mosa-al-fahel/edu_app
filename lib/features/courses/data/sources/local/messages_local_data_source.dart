import 'package:edu_app/core/services/hive/hive_services.dart';
import 'package:edu_app/features/chat_helper/domain/entity/chat_messages_entity.dart';

class CourseMessagesLocalDataSource {
  final HiveServices<ChatMessagesEntity> _hiveServices;
  CourseMessagesLocalDataSource(this._hiveServices);
  String boxName = 'coursesMessagesBoxC';
  Future<List<ChatMessagesEntity>> getCoursesChatHistory() async {
    final chatHistory = await _hiveServices.getElements(boxName);
    return chatHistory;
  }

  Future<void> saveMessage(ChatMessagesEntity element) async {
    await _hiveServices.storeElement(boxName, element);
  }
}
