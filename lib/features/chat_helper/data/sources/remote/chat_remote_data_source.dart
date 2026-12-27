import 'package:edu_app/core/services/gemini/gemini_ai.dart';

class ChatRemoteDataSource {
  ChatRemoteDataSource(this._aiGemini);
  final GeminiAi _aiGemini;
   Future<String> sendPrompt(String prompt,String ? instructions) async {
    final repsonse = await _aiGemini.generateTextResponse(
      promptText: prompt,
      systemInstructions: instructions,
    );
    
    return repsonse;
  }
}
