import 'package:edu_app/features/chat_helper/domain/entity/chat_messages_entity.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';

class ChatTurnAdapter extends TypeAdapter<ChatMessagesEntity> {
  @override
  final int typeId = 0; // تأكد أنه غير مكرر في المشروع

  @override
  ChatMessagesEntity read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++)
        reader.readByte(): reader.read(),
    };

    return ChatMessagesEntity(
        prompt:  (fields[0] as String?) ?? '',
       aiResponse:  (fields[1] as String?) ?? '',
    date:    (fields[2] as DateTime?) ?? DateTime.now(),
     );
  }

  @override
  void write(BinaryWriter writer, ChatMessagesEntity obj) {
    writer
      ..writeByte(3)  
      ..writeByte(0)
      ..write(obj.prompt)
      ..writeByte(1)
      ..write(obj.aiResponse)
      ..writeByte(2)
      ..write(obj.date)
       
      ;
  }
}