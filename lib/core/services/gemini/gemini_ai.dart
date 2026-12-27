import 'package:firebase_ai/firebase_ai.dart';

class GeminiAi {
  // GeminiAi._();
  // static final GeminiAi _geminiAi = GeminiAi._();
  // factory GeminiAi() => _geminiAi;

  Future<String> generateTextResponse({
    required String promptText,
    String? systemInstructions,
  }) async {
    final GenerativeModel aiModel = FirebaseAI.googleAI().generativeModel(
      model: 'gemini-3.5-flash-lite',
      systemInstruction: systemInstructions != null
          ? Content.system(systemInstructions)
          : null,
    );
    final response = await aiModel.generateContent([Content.text(promptText)]);
    final responseText = response.text;

    if (responseText == null || responseText.isEmpty) {
      throw Exception('RESPONSE IS NOT ACCURATE');
    }
    return responseText;
  }

  Future<String> generateSpecifiedRespone({
    required String prompText,
    required Schema responseSchema,
    String? systemInstructions,
  }) async {
    final GenerativeModel aiModel = FirebaseAI.googleAI().generativeModel(
      model: 'gemini-3.5-flash-lite',

      generationConfig: GenerationConfig(
        responseSchema: responseSchema,
        responseMimeType: 'application/json',
      ),
      systemInstruction: systemInstructions != null
          ? Content.system(systemInstructions)
          : null,
    );
    final prompt = [Content.text(prompText)];
    final response = await aiModel.generateContent(prompt);
    final responseText = response.text;
    if (responseText == null || responseText.isEmpty) {
      throw Exception('RESPONSE IS NOT ACCURATE');
    }
    return responseText;
  }
}
