import 'package:edu_app/core/services/gemini/gemini_ai.dart';
import 'package:edu_app/core/services/hive/hive_services.dart';
import 'package:edu_app/features/chat_helper/data/repository/chat_repo_imp.dart';
import 'package:edu_app/features/chat_helper/data/sources/local/chat_local_data_source.dart';
import 'package:edu_app/features/chat_helper/data/sources/remote/chat_remote_data_source.dart';
import 'package:edu_app/features/chat_helper/domain/entity/chat_messages_entity.dart';
import 'package:edu_app/features/chat_helper/domain/usecase/get_chat_history_usecase.dart';
import 'package:edu_app/features/chat_helper/domain/usecase/send_prompt_for_help_usecase.dart';
import 'package:edu_app/features/chat_helper/presentation/cubit/chat_helper_cubit.dart';
import 'package:edu_app/features/courses/data/repository_imp/courses_repo_imp.dart';
import 'package:edu_app/features/courses/data/sources/local/course_local_data_source.dart';
import 'package:edu_app/features/courses/data/sources/local/messages_local_data_source.dart';
import 'package:edu_app/features/courses/data/sources/remote/courses_remote_data_source.dart';
import 'package:edu_app/features/courses/domain/entity/course_entity.dart';
import 'package:edu_app/features/courses/domain/usacases/delete_course_use_case.dart';
import 'package:edu_app/features/courses/domain/usacases/generate_course_use_case.dart';
import 'package:edu_app/features/courses/domain/usacases/get_courses_chat_use_case.dart';
import 'package:edu_app/features/courses/domain/usacases/get_courses_usecase.dart';
import 'package:edu_app/features/courses/domain/usacases/save_course_use_case.dart';
import 'package:edu_app/features/courses/presentation/cubit/courses_cubit.dart';
import 'package:get_it/get_it.dart';

final dI = GetIt.instance;
void configureDependencies() {
  dI.registerLazySingleton<GeminiAi>(() => GeminiAi());
  dI.registerLazySingleton<HiveServices<ChatMessagesEntity>>(
    () => HiveServices<ChatMessagesEntity>(),
  );
  dI.registerLazySingleton<ChatLocalDataSource>(
    () => ChatLocalDataSource(dI<HiveServices<ChatMessagesEntity>>()),
  );

  dI.registerLazySingleton<ChatRemoteDataSource>(
    () => ChatRemoteDataSource(dI<GeminiAi>()),
  );

  dI.registerLazySingleton<ChatRepoImp>(
    () => ChatRepoImp(dI<ChatRemoteDataSource>(), dI<ChatLocalDataSource>()),
  );
  dI.registerLazySingleton<SendPromptForHelpUseCase>(
    () => SendPromptForHelpUseCase(dI<ChatRepoImp>()),
  );
  dI.registerLazySingleton<GetChatHistoryUsecase>(
    () => GetChatHistoryUsecase(dI<ChatRepoImp>()),
  );

  dI.registerFactory<ChatHelperCubit>(
    () => ChatHelperCubit(
      dI<SendPromptForHelpUseCase>(),
      dI<GetChatHistoryUsecase>(),
    ),
  );
  //courses features
  dI.registerLazySingleton<HiveServices<CourseEntity>>(
    () => HiveServices<CourseEntity>(),
  );
  dI.registerLazySingleton<CoursesLocalDataSource>(
    () => CoursesLocalDataSource(dI<HiveServices<CourseEntity>>()),
  );
  dI.registerLazySingleton<CourseMessagesLocalDataSource>(
    () => CourseMessagesLocalDataSource(dI<HiveServices<ChatMessagesEntity>>()),
  );

  dI.registerLazySingleton<CoursesRemoteDataSource>(
    () => CoursesRemoteDataSource(dI<GeminiAi>()),
  );
  dI.registerLazySingleton<CoursesRepoImp>(
    () => CoursesRepoImp(
      coursesRemoteDataSource: dI<CoursesRemoteDataSource>(),
      courseLocalDataSource: dI<CoursesLocalDataSource>(),
      courseMessagesLocalDataSource: dI<CourseMessagesLocalDataSource>(),
    ),
  );
  dI.registerLazySingleton<GetCoursesUsecase>(
    () => GetCoursesUsecase(dI<CoursesRepoImp>()),
  );
  dI.registerLazySingleton<GetCoursesChatUseCase>(
    () => GetCoursesChatUseCase(dI<CoursesRepoImp>()),
  );
  dI.registerLazySingleton<GenerateCourseUseCase>(
    () => GenerateCourseUseCase(dI<CoursesRepoImp>()),
  );
  dI.registerLazySingleton<DeleteCourseUseCase>(
    () => DeleteCourseUseCase(dI<CoursesRepoImp>()),
  );
  dI.registerLazySingleton<SaveCourseUseCase>(
    () => SaveCourseUseCase(dI<CoursesRepoImp>()),
  );
  dI.registerFactory<CoursesCubit>(
    () => CoursesCubit(
      dI<GetCoursesUsecase>(),
      dI<GenerateCourseUseCase>(),
      dI<GetCoursesChatUseCase>(),
      dI<DeleteCourseUseCase>(),
      dI<SaveCourseUseCase>(),
    ),
  );
}
