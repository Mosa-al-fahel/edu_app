part of 'courses_cubit.dart';

enum CoursesStates { initial, empty, loading, success, failed }

class CoursesState extends Equatable {
  final CoursesStates coursesState;
  final CoursesStates chatState;
  final CoursesStates promptState;
  final List<CourseEntity> storedCourses;
  final List<ChatMessagesEntity> chatHistoryMessages;
  final String? coursesError;
  final String? chatError;
  final String? promptError;

  const CoursesState({
    this.chatState = CoursesStates.initial,
    this.coursesState = CoursesStates.initial,
    this.promptState = CoursesStates.initial,
    this.storedCourses = const [],
    this.chatHistoryMessages = const [],
    this.coursesError,
    this.chatError,
    this.promptError,
  });
  CoursesState copyWith({
    CoursesStates? coursesState,
    CoursesStates? promptState,
    CoursesStates? chatState,
    List<CourseEntity>? storedCourses,
    List<ChatMessagesEntity>? chatHistoryMessages,
    String? coursesError,
    String? chatError,
    String? promptError,
  }) {
    return CoursesState(
      chatState: chatState ?? this.chatState,
      coursesState: coursesState ?? this.coursesState,
      storedCourses: storedCourses ?? this.storedCourses,
      promptState: promptState ?? this.promptState,
      chatHistoryMessages: chatHistoryMessages ?? this.chatHistoryMessages,
      coursesError: coursesError ?? this.coursesError,
      chatError: chatError ?? this.chatError,
      promptError: promptError ?? this.promptError,
    );
  }

  @override
  List<Object> get props => [
    coursesState,
    chatState,
    storedCourses,
    promptState,
    chatHistoryMessages,
  ];
}
