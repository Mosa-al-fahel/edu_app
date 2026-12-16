import 'package:bloc/bloc.dart';
import 'package:edu_app/features/chat_helper/domain/usecase/send_prompt_for_help_usecase.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

part 'chat_helper_state.dart';

class ChatHelperCubit extends Cubit<ChatHelperState> {
  ChatHelperCubit(this.sendPromptForHelpUseCase) : super(ChatHelperInitial());
  TextEditingController textEditingController = TextEditingController();
  final SendPromptForHelpUseCase sendPromptForHelpUseCase;
  List<String> responses = [];
  Future<void> sendpromptToHelp() async {
    emit(ChatHelperLoading());
    try {
      final response = await sendPromptForHelpUseCase.sendPeomptForHelp(
        textEditingController.text,
        'make it short and cleer',
      );
      textEditingController.clear();

      responses.add(response);
      emit(ChatHelperSuccess(responses));
    } catch (error) {
      emit(ChatHelperFailed());
    }
  }

  @override
  Future<void> close() async {
    textEditingController.dispose();
    return super.close();
  }
}
