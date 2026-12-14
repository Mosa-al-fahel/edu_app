import 'package:firebase_ai/firebase_ai.dart';

class GeminiAi {
  late final GenerativeModel _model;
  GeminiAi() {
    _model = FirebaseAI.googleAI().generativeModel(
      model: 'gemini-3.5-flash-lite',
      systemInstruction: Content.system(
        'i want a short useful answers at this flutter app.',
      ),
    );
  }
  Future<String> sendPrompt(String promptText) async {
    final trimmedPrompt = promptText.trim();
    if (trimmedPrompt.isEmpty) {
      throw ArgumentError('empty text ..');
    }
    final response = await _model.generateContent([
      Content.text(trimmedPrompt),
    ]);
    final textResult = response.text;
    if (textResult == null) {
      throw Exception('no response');
    }
    return textResult.trim();
  }
}
