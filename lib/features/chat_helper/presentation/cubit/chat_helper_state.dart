part of 'chat_helper_cubit.dart';

sealed class ChatHelperState extends Equatable {
  const ChatHelperState();

  @override
  List<Object> get props => [];
}

final class ChatHelperInitial extends ChatHelperState {}

final class ChatHelperLoading extends ChatHelperState {}

final class ChatHelperEmpty extends ChatHelperState {}

final class ChatHelperSuccess extends ChatHelperState {
  final List<ChatMessagesEntity> aiResponse;
  const ChatHelperSuccess(this.aiResponse);
  @override
  List<Object> get props => [aiResponse];
}

final class ChatHelperFailed extends ChatHelperState {
  final String failureMessage;
  const ChatHelperFailed(this.failureMessage);
}
