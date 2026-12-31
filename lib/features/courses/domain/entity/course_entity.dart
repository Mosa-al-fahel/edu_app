import 'package:equatable/equatable.dart';

class CourseEntity extends Equatable {
  const CourseEntity({
    this.name,
    this.article,
    this.lessons,
    this.progress,
    this.courseDone,
  });

  final String? name;
  final List<LessonEntity>? lessons;
  final int? progress;
  final bool? courseDone;
  final String? article;
  CourseEntity copyWith({int? progress,List<LessonEntity>? lessons}) {
    return CourseEntity(
      article: article,
      courseDone: courseDone,
      lessons: lessons ?? this.lessons,
      name: name,
      progress: progress ?? this.progress,
    );
  }

  @override
  List<Object?> get props => [name, article, lessons, progress, courseDone];
}

class LessonEntity extends Equatable {
  const LessonEntity({
    this.title,
    this.article,
    this.links,
    this.number,
    this.episodeDone,
  });

  final String? title;
  final String? article;
  final List<String>? links;
  final int? number;
  final bool? episodeDone;
  LessonEntity copyWith({bool? episodeDone, int ? number}) {
    return LessonEntity(
      article: article,
      links: links,
      number: number ?? number,
      title: title,
      episodeDone: episodeDone ?? this.episodeDone,
    );
  }

  @override
  List<Object?> get props => [title, article, links, number, episodeDone];
}
