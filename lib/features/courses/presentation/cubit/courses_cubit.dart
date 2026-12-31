import 'package:bloc/bloc.dart';
import 'package:edu_app/core/network/error_handler.dart';
import 'package:edu_app/features/chat_helper/domain/entity/chat_messages_entity.dart';
import 'package:edu_app/features/courses/domain/entity/course_entity.dart';
import 'package:edu_app/features/courses/domain/usacases/delete_course_use_case.dart';
import 'package:edu_app/features/courses/domain/usacases/generate_course_use_case.dart';
import 'package:edu_app/features/courses/domain/usacases/get_courses_chat_use_case.dart';
import 'package:edu_app/features/courses/domain/usacases/get_courses_usecase.dart';
import 'package:edu_app/features/courses/domain/usacases/save_course_use_case.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
part 'courses_state.dart';

class CoursesCubit extends Cubit<CoursesState> {
  CoursesCubit(
    this._getCoursesUsecase,
    this._generateCourseUseCase,
    this._getCoursesChatUseCase,
    this._deleteCourseUseCase,
    this._saveCourseUseCase,
  ) : super(CoursesState());
  final GetCoursesUsecase _getCoursesUsecase;
  final GenerateCourseUseCase _generateCourseUseCase;
  final GetCoursesChatUseCase _getCoursesChatUseCase;
  final DeleteCourseUseCase _deleteCourseUseCase;
  final SaveCourseUseCase _saveCourseUseCase;
  List<ChatMessagesEntity> _chatMessages = [];
  List<CourseEntity> _courses = [];
  final TextEditingController textEditingController = TextEditingController();
  Future<void> loadCourses() async {
    final response = await _getCoursesUsecase();
    switch (response) {
      case SuccessResult(data: var courses):
        _courses = courses;
        emit(
          state.copyWith(
            coursesState: CoursesStates.success,
            storedCourses: courses,
          ),
        );
      case FailureResult(errorMessage: var error):
        emit(
          state.copyWith(
            coursesState: CoursesStates.failed,
            coursesError: error,
          ),
        );
    }
  }

  Future<void> generateCourse() async {
    final prompt = textEditingController.text;
    final message = ChatMessagesEntity(prompt: prompt);
    textEditingController.clear();
    if (_chatMessages.isEmpty) {
      _chatMessages = [message];
    } else {
      _chatMessages = [..._chatMessages, message];
    }

    emit(state.copyWith(chatState: CoursesStates.success ,chatHistoryMessages: [..._chatMessages]));
    final response = await _generateCourseUseCase(prompt);
    final index = _chatMessages.length - 1;
    switch (response) {
      case SuccessResult(data: var data):
        _chatMessages[index] = message.copyWith(data.name);
        emit(
          state.copyWith(
            promptState: CoursesStates.success,
            chatState: CoursesStates.success,
            storedCourses: [..._courses, data],
          ),
        );

      case FailureResult(errorMessage: var errorMessage):
        _chatMessages[index] = message.copyWith(errorMessage);
    }

    emit(state.copyWith(chatHistoryMessages: [..._chatMessages]));
  }

  Future<void> loadChatHistory() async {
    emit(state.copyWith(chatState: CoursesStates.loading));
    final response = await _getCoursesChatUseCase();
    switch (response) {
      case SuccessResult(data: var data):
        final bool isItEmpty = data.isEmpty;
        _chatMessages = data;
        emit(
          state.copyWith(
            chatState: isItEmpty ? CoursesStates.empty : CoursesStates.success,
            chatHistoryMessages: isItEmpty ? [] : _chatMessages,
          ),
        );
      case FailureResult(errorMessage: var errorMessage):
        emit(
          state.copyWith(
            chatState: CoursesStates.failed,
            chatError: errorMessage,
          ),
        );
    }
  }

  Future<void> markLessonAsDone(CourseEntity course, int lessonNumber) async {
    final current = state.storedCourses.firstWhere(
      (c) => c.name == course.name,
      orElse: () => course,
    );

    final lessons = (current.lessons ?? [])
        .map<LessonEntity>(
          (l) => l.number == lessonNumber ? l.copyWith(episodeDone: true) : l,
        )
        .toList();
    if (lessons.isEmpty) return;

    final done = lessons.where((l) => l.episodeDone ?? false).length;
    final updated = current.copyWith(
      lessons: lessons,
      progress: (done * 100 / lessons.length).round(),
    );

    final saved = await _saveCourseUseCase(updated);
    if (isClosed || saved is FailureResult) return;

    emit(
      state.copyWith(
        storedCourses: _courses
            .map((c) => c.name == updated.name ? updated : c)
            .toList(),
      ),
    );
  }

  Future<void> deleteCourse(String courseName) async {
    emit(state.copyWith(coursesState: CoursesStates.loading));
    final response = await _deleteCourseUseCase(courseName);
    switch (response) {
      case SuccessResult():
        _courses.removeWhere((c) => c.name == courseName);
        emit(
          state.copyWith(
            coursesState: CoursesStates.success,
            storedCourses: _courses,
          ),
        );
      case FailureResult(errorMessage: var error):
        emit(
          state.copyWith(
            coursesState: CoursesStates.failed,
            coursesError: error,
          ),
        );
    }
  }

  @override
  Future<void> close() {
    textEditingController.dispose();
    return super.close();
  }
}
