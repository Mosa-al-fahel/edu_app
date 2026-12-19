import 'package:edu_app/core/services/gemini/gemini_ai.dart';
import 'package:edu_app/core/services/hive/hive_services.dart';
import 'package:edu_app/features/chat_helper/data/repository/chat_repo_imp.dart';
import 'package:edu_app/features/chat_helper/domain/entity/chat_messages_entity.dart';
import 'package:edu_app/features/chat_helper/domain/usecase/get_chat_history_usecase.dart';
import 'package:edu_app/features/chat_helper/domain/usecase/send_prompt_for_help_usecase.dart';
import 'package:edu_app/features/chat_helper/presentation/cubit/chat_helper_cubit.dart';
import 'package:get_it/get_it.dart';

final dI = GetIt.instance;
void configureDependencies() {
  dI.registerLazySingleton<GeminiAi>(() => GeminiAi());
  dI.registerLazySingleton<HiveServices<ChatMessagesEntity>>(() => HiveServices<ChatMessagesEntity>());
  //
  dI.registerLazySingleton<ChatRepoImp>(
    () => ChatRepoImp(dI<GeminiAi>(), dI<HiveServices<ChatMessagesEntity>>()),
  );
  dI.registerLazySingleton<SendPromptForHelpUseCase>(
    () => SendPromptForHelpUseCase(dI<ChatRepoImp>()),
  );
  dI.registerLazySingleton<GetChatHistoryUsecase>(
    () => GetChatHistoryUsecase(dI<ChatRepoImp>()),
  );
  //
  dI.registerFactory<ChatHelperCubit>(
    () => ChatHelperCubit(
      dI<SendPromptForHelpUseCase>(),
      dI<GetChatHistoryUsecase>(),
    ),
  );
}
