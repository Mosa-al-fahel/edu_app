part of 'courses_cubit.dart';

enum CoursesStates { initial, empty, loading, success, failed }

class CoursesState extends Equatable {
  final CoursesStates coursesState;
  final CoursesStates chatState;
   final List<CourseEntity> storedCourses;
  final List<ChatMessagesEntity> chatHistoryMessages;
  final String? coursesError;
  final String? chatError;
 
  const CoursesState({
    this.chatState = CoursesStates.initial,
    this.coursesState = CoursesStates.initial,
     this.storedCourses = const [],
    this.chatHistoryMessages = const [],
    this.coursesError,
    this.chatError,
   });
  CoursesState copyWith({
    CoursesStates? coursesState,
     CoursesStates? chatState,
    List<CourseEntity>? storedCourses,
    List<ChatMessagesEntity>? chatHistoryMessages,
    String? coursesError,
    String? chatError,
   }) {
    return CoursesState(
      chatState: chatState ?? this.chatState,
      coursesState: coursesState ?? this.coursesState,
      storedCourses: storedCourses ?? this.storedCourses,
       chatHistoryMessages: chatHistoryMessages ?? this.chatHistoryMessages,
      coursesError: coursesError ?? this.coursesError,
      chatError: chatError ?? this.chatError,
     );
  }

  @override
  List<Object> get props => [
    coursesState,
    chatState,
    storedCourses,
    chatHistoryMessages,
  ];
}
