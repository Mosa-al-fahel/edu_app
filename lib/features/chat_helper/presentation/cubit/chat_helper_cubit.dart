import 'package:bloc/bloc.dart';
import 'package:edu_app/core/network/error_handler.dart';
import 'package:edu_app/features/chat_helper/domain/entity/chat_messages_entity.dart';
import 'package:edu_app/features/chat_helper/domain/usecase/get_chat_history_usecase.dart';
import 'package:edu_app/features/chat_helper/domain/usecase/send_prompt_for_help_usecase.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
part 'chat_helper_state.dart';

class ChatHelperCubit extends Cubit<ChatHelperState> {
  ChatHelperCubit(this._sendPromptForHelpUseCase, this._getChatHistoryUsecase)
    : super(ChatHelperInitial());
  final TextEditingController textEditingController = TextEditingController();
  final SendPromptForHelpUseCase _sendPromptForHelpUseCase;
  final GetChatHistoryUsecase _getChatHistoryUsecase;
  final GlobalKey<FormState> formkey = GlobalKey<FormState>();
  static List<ChatMessagesEntity> _responses = [];

  Future<void> sendpromptToHelp() async {
    final String prompt = textEditingController.text;
    final response = await _sendPromptForHelpUseCase.sendPeomptForHelp(
      prompt,
      'make it short and cleer',
    );
    textEditingController.clear();

    switch (response) {
      case SuccessResult(data: var aiResponse):
        emit(ChatHelperSuccess([..._responses, aiResponse]));
      case FailureResult(errorMessage: var errorMessage):
        final responseFailed = ChatMessagesEntity(
          aiResponse: errorMessage,
          prompt: prompt,
          date: DateTime.now(),
        );

        emit(ChatHelperSuccess([..._responses, responseFailed]));
    }
  }

  Future<void> getChatHistory() async {
    emit(ChatHelperLoading());
    final response = await _getChatHistoryUsecase();
    switch (response) {
      case SuccessResult(data: var messagesHistory):
        if (messagesHistory.isNotEmpty) {
          _responses = messagesHistory;
          emit(ChatHelperSuccess(_responses));
        } else {
          emit(ChatHelperEmpty());
        }

      case FailureResult(errorMessage: var error):
        emit(ChatHelperFailed(error));
    }
  }

  @override
  Future<void> close() {
    textEditingController.dispose();
    return super.close();
  }
}
