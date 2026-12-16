import 'package:edu_app/features/chat_helper/presentation/cubit/chat_helper_cubit.dart';
import 'package:edu_app/features/chat_helper/presentation/widgets/bloc_builder/chat_helper_bloc_builder.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChatHelper extends StatelessWidget {
  const ChatHelper({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 6),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              ChatHelperBlocBuilder(),

              Form(
                key: GlobalKey<FormState>(),
                child: Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: context
                            .read<ChatHelperCubit>()
                            .textEditingController,

                        decoration: InputDecoration(
                          fillColor: const Color.fromARGB(255, 255, 229, 237),
                          hintText: 'hello',
                          filled: true,
                        ),
                      ),
                    ),
                    SizedBox(width: 2),
                    GestureDetector(
                      onTap: () =>
                          context.read<ChatHelperCubit>().sendpromptToHelp(),
                      child: Icon(
                        Icons.send,
                        color: const Color.fromARGB(255, 174, 0, 58),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
