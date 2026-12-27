import 'package:edu_app/features/courses/domain/entity/course_entity.dart';
import 'package:hive_ce_flutter/hive_ce_flutter.dart';

class CourseEntityAdapter extends TypeAdapter<CourseEntity> {
  @override
  final int typeId = 2; 
  @override
  CourseEntity read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return CourseEntity(
      article: fields[0] as String?,
      courseDone: fields[1] as bool?,
      lessons: (fields[2] as List?)?.cast<LessonEntity>(),
      name: fields[3] as String?,
      progress: fields[4] as int?,
    );
  }

  @override
  void write(BinaryWriter writer, CourseEntity obj) {
    writer
      ..writeByte(5)  
      ..writeByte(0)
      ..write(obj.article)
      ..writeByte(1)
      ..write(obj.courseDone)
      ..writeByte(2)
      ..write(obj.lessons)
      ..writeByte(3)
      ..write(obj.name)
      ..writeByte(4)
      ..write(obj.progress);
  }
}
 