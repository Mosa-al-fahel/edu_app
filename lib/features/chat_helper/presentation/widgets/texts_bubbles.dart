import 'package:edu_app/features/chat_helper/domain/entity/chat_messages_entity.dart';
import 'package:flutter/material.dart';

Widget buildMessageItem(ChatMessagesEntity message) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      _messageBuddle(text: message.prompt!, amISender: true),
      if (message.aiResponse == null)
        const Padding(
          padding: EdgeInsets.all(8),
          child: SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
        )
      else
        _messageBuddle(text: message.aiResponse!, amISender: false),
    ],
  );
}

Widget _messageBuddle({required String text, required bool amISender}) {
  return Align(
    alignment: amISender
        ? AlignmentGeometry.topRight
        : AlignmentGeometry.topLeft,
    child: Container(
      padding: EdgeInsets.all(6),
      margin: EdgeInsets.symmetric(vertical: 4),
      constraints: BoxConstraints(maxWidth: 270),
      decoration: BoxDecoration(
        color: Colors.blueGrey,
        borderRadius: BorderRadius.all(Radius.circular(12)),
      ),
      child: Text(text),
    ),
  );
}
