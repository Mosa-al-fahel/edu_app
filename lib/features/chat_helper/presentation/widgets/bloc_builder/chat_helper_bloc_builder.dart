import 'package:edu_app/features/chat_helper/presentation/cubit/chat_helper_cubit.dart';
import 'package:edu_app/features/chat_helper/presentation/widgets/texts_bubbles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChatHelperBlocBuilder extends StatelessWidget {
  const ChatHelperBlocBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ChatHelperCubit, ChatHelperState>(
      builder: ((context, state) {
        if (state is ChatHelperLoading) {
          return Center(
            child: Text(
              "loading your chat history",
              style: TextStyle(color: Colors.black),
            ),
          );
        }
        if (state is ChatHelperSuccess) {
          return Expanded(
            child: ListView.builder(
              reverse: true,
              controller: context.read<ChatHelperCubit>().listsScrollController,
              itemCount: state.aiResponse.length,
              itemBuilder: ((context, index) {
                final List reversed = state.aiResponse.reversed.toList();
                return buildMessageItem(reversed[index]);
              }),
            ),
          );
        }
        if (state is ChatHelperEmpty) {
          return Center(
            child: Text(
              "start a creative conversation",
              style: TextStyle(color: Colors.black),
            ),
          );
        } else {
          return Center(
            child: Text(
              "no state emited",
              style: TextStyle(color: Colors.black),
            ),
          );
        }
      }),
    );
  }
}
