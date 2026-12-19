import 'package:dio/dio.dart';

enum ResponseStatus { sending, send, failed }

class ChatMessagesEntity {
  final String? prompt;
  final String? aiResponse;
  final DateTime? date;
   
  ChatMessagesEntity({this.prompt, this.aiResponse, this.date });
  ChatMessagesEntity copyWith(String? aiResponse, Response? status) {
    return ChatMessagesEntity(
      prompt: prompt,
      aiResponse:    aiResponse ??this.aiResponse,
      date: date,
 
    );
  }
}
