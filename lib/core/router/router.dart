import 'package:edu_app/core/router/routs.dart';
import 'package:edu_app/core/services/gemini/gemini_ai.dart';
import 'package:edu_app/features/chat_helper/data/repository/chat_repo_imp.dart';
import 'package:edu_app/features/chat_helper/domain/usecase/send_prompt_for_help_usecase.dart';
import 'package:edu_app/features/chat_helper/presentation/cubit/chat_helper_cubit.dart';
import 'package:edu_app/features/chat_helper/presentation/screens/chat_helper.dart';
import 'package:edu_app/homepage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AppRouter {
  Route getRouts(RouteSettings setting) {
    switch (setting.name) {
      case AppRouts.homePage:
        return MaterialPageRoute(builder: ((context) => MyHomePage(title: "")));
      case AppRouts.chatHelper:
        return MaterialPageRoute(
          builder: ((context) => BlocProvider(
            create: (context) => ChatHelperCubit(
              SendPromptForHelpUseCase(ChatRepoImp(GeminiAi())),
            ),
            child: ChatHelper(),
          )),
        );
      default:
        return MaterialPageRoute(
          builder: ((context) =>
              Scaffold(body: Center(child: Text('no route')))),
        );
    }
  }
}
