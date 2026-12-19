 

 

class ChatMessagesEntity {
  final String? prompt;
  final String? aiResponse;
  final DateTime? date;
   
  ChatMessagesEntity({this.prompt, this.aiResponse, this.date });
  ChatMessagesEntity copyWith(String? aiResponse ) {
    return ChatMessagesEntity(
      prompt: prompt,
      aiResponse:    aiResponse ??this.aiResponse,
      date: date,
 
    );
  }
}
