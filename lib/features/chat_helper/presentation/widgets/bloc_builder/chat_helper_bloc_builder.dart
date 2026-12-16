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
          return Center(child: CircularProgressIndicator());
        }
        if (state is ChatHelperSuccess) {
          return Expanded(
            child: ListView.builder(
              reverse: true,
              itemCount: state.aiResponse.length,
              itemBuilder: ((context, index) => TextsBubbles(
                amISender: false,
                text: state.aiResponse[index],
              )),
            ),
          );
        } else {
          return Center(
            child: Text(
              "state.aiResponse.toString()",
              style: TextStyle(color: Colors.black),
            ),
          );
        }
      }),
    );
  }
}
