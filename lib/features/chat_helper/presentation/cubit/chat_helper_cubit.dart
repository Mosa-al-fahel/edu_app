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
  ScrollController listsScrollController = ScrollController();
  List<ChatMessagesEntity> _responses = [];
  void _scrollToBottom() {
    if (listsScrollController.hasClients) {
      listsScrollController.jumpTo(
        listsScrollController.position.minScrollExtent,
      );
    }
  }

  Future<void> sendpromptToHelp() async {
    _scrollToBottom();
    final String prompt = textEditingController.text;
    if (prompt.isEmpty) return;
    textEditingController.clear();
    _scrollToBottom();

    //show the message instantly in the ui , dont wait the usecase result.
    final ChatMessagesEntity model = ChatMessagesEntity(prompt: prompt);
    _responses = [..._responses, model];
    final index = _responses.length - 1;
    emit(ChatHelperSuccess([..._responses]));
    final response = await _sendPromptForHelpUseCase.sendPeomptForHelp(
      prompt,
      'make it short and cleer',
    );
    if (isClosed) return;

    List<ChatMessagesEntity> updated = [..._responses];
    switch (response) {
      case SuccessResult(data: var aiResponse):
        updated[index] = aiResponse;
      case FailureResult(errorMessage: var errorMessage):
        updated[index] = model.copyWith(errorMessage);
    }
    _scrollToBottom();
    _responses = updated;
    emit(ChatHelperSuccess(_responses));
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
    listsScrollController.dispose();
    return super.close();
  }
}
