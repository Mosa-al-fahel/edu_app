import 'dart:io';

import 'package:equatable/equatable.dart';
import 'package:firebase_ai/firebase_ai.dart';
import 'package:firebase_core/firebase_core.dart';

sealed class ResponseResult<R> extends Equatable {
  const ResponseResult._();
  const factory ResponseResult.failure(String errorMessage) = FailureResult<R>;
  const factory ResponseResult.success(R data) = SuccessResult<R>;

  Object? get data => null;
}

final class FailureResult<R> extends ResponseResult<R> {
  final String errorMessage;

  const FailureResult(this.errorMessage) : super._();

  @override
  List<Object?> get props => [errorMessage];
}

final class SuccessResult<R> extends ResponseResult<R> {
  @override
  final R data;

  const SuccessResult(this.data) : super._();

  @override
  List<Object?> get props => [data];
}

abstract final class ErrorHandler {
  static String handleError(Object error) {
    return switch (error) {
      SocketException() => 'Check your network connection.',
      FinishReason() => mapFinishReason(error),
      FirebaseAIException(:final message) =>
        message.isNotEmpty ? message : 'AI service error, plesase try again.',
      FirebaseException(:final message) =>
        message ??
            'An Unexpected Issue occured in the service , try again later.',
      _ => 'Something went wrong.',
    };
  }

  static String mapFinishReason(FinishReason? reason) {
    return switch (reason) {
      FinishReason.safety => 'Response was blocked due to safety filters.',
      FinishReason.maxTokens => 'Response reached the maximum token limit.',
      FinishReason.tooManyToolCalls => 'Too many calls, please try later.',

      _ => 'some thing went wrong',
    };
  }
}
