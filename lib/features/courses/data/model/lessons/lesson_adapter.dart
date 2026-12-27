import 'package:edu_app/features/courses/domain/entity/course_entity.dart';
import 'package:hive_ce_flutter/hive_ce_flutter.dart';

class LessonEntityAdapter extends TypeAdapter<LessonEntity> {
  @override
  final int typeId = 1;

  @override
  LessonEntity read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return LessonEntity(
      title: fields[0] as String? ?? "",
      article: fields[1] as String? ?? "",
      episodeDone: fields[2] as bool? ?? false,
      links: (fields[3] as List?)?.cast<String>(),
      number: fields[4] as int?,
    );
  }

  @override
  void write(BinaryWriter writer, LessonEntity obj) {
    writer
      ..writeByte(5)  
      ..writeByte(0)
      ..write(obj.title)
      ..writeByte(1)
      ..write(obj.article)
      ..writeByte(2)
      ..write(obj.episodeDone)
      ..writeByte(3)
      ..write(obj.links)
      ..writeByte(4)
      ..write(obj.number);
  }
}