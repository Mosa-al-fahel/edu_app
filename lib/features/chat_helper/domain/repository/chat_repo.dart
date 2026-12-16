abstract class ChatRepo {
  Future<String> sendPromptToChat(String promptText, String systemInstructions);
}
