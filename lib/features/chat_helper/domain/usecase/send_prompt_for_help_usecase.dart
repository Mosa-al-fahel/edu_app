import 'package:edu_app/features/chat_helper/domain/repository/chat_repo.dart';

class SendPromptForHelpUseCase {
  final ChatRepo _chatRepo;
  SendPromptForHelpUseCase(this._chatRepo);
  Future<String> sendPeomptForHelp(
    String promptText,
    String systemInstructions,
  ) async => await _chatRepo.sendPromptToChat(promptText, systemInstructions);
}
