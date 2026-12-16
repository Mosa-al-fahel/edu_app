part of 'chat_helper_cubit.dart';

sealed class ChatHelperState extends Equatable {
  const ChatHelperState();

  @override
  List<Object> get props => [];
}

final class ChatHelperInitial extends ChatHelperState {}

final class ChatHelperLoading extends ChatHelperState {}

final class ChatHelperSuccess extends ChatHelperState {
  final List<String> aiResponse;
  const ChatHelperSuccess(this.aiResponse);
}

final class ChatHelperFailed extends ChatHelperState {}
