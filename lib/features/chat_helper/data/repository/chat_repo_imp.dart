import 'package:edu_app/core/services/gemini/gemini_ai.dart';
import 'package:edu_app/features/chat_helper/domain/repository/chat_repo.dart';

class ChatRepoImp implements ChatRepo {
  final GeminiAi _aiModel;
  ChatRepoImp(this._aiModel);
  @override
  Future<String> sendPromptToChat(
    String promptText,
    String systemInstructions,
  ) async {
    try {
      return await _aiModel.generateTextResponse(
        promptText: promptText,
        systemInstructions: systemInstructions,
      );
    } catch (error) {
      print("$error the error is in the repository impt" );
      throw (error.toString());
    }
  }
}
