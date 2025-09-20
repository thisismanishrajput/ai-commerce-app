// AI Chat Events
import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart' show Emitter, Bloc;

import '../../../../services/service_locator.dart';
import '../../data/model/chat_model.dart';

abstract class AIChatEvent {}

class SendMessageEvent extends AIChatEvent {
  final String message;
  final String agent;

  SendMessageEvent({
    required this.message,
    this.agent = 'gemini',
  });
}

class ClearChatEvent extends AIChatEvent {}

class RetryMessageEvent extends AIChatEvent {
  final String messageId;

  RetryMessageEvent({required this.messageId});
}

// AI Chat State
class AIChatState {
  final List<ChatMessage> messages;
  final bool isLoading;
  final String? error;

  const AIChatState({
    this.messages = const [],
    this.isLoading = false,
    this.error,
  });

  AIChatState copyWith({
    List<ChatMessage>? messages,
    bool? isLoading,
    String? error,
  }) {
    return AIChatState(
      messages: messages ?? this.messages,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

// AI Chat Bloc
class AIChatBloc extends Bloc<AIChatEvent, AIChatState> {
  AIChatBloc() : super(const AIChatState()) {
    on<SendMessageEvent>(_sendMessage);
    on<ClearChatEvent>(_clearChat);
    on<RetryMessageEvent>(_retryMessage);
  }

  final AIChatRepo _aiChatRepo = serviceLocator<AIChatRepo>();

  FutureOr<void> _sendMessage(SendMessageEvent event, Emitter<AIChatState> emit) async {
    // Add user message
    final userMessage = ChatMessage(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      text: event.message,
      isUser: true,
      timestamp: DateTime.now(),
      status: MessageStatus.sent,
    );

    // Add loading AI message
    final loadingMessage = ChatMessage(
      id: '${DateTime.now().millisecondsSinceEpoch + 1}',
      text: 'AI is thinking...',
      isUser: false,
      timestamp: DateTime.now(),
      status: MessageStatus.sending,
    );

    emit(state.copyWith(
      messages: [...state.messages, userMessage, loadingMessage],
      isLoading: true,
      error: null,
    ));

    // Send to AI
    final result = await _aiChatRepo.searchWithAI(
      query: event.message,
      agent: event.agent,
    );

    result.fold(
          (error) {
        // Replace loading message with error message
        final errorMessage = ChatMessage(
          id: loadingMessage.id,
          text: 'Sorry, I encountered an error. Please try again.',
          isUser: false,
          timestamp: DateTime.now(),
          status: MessageStatus.error,
        );

        final updatedMessages = state.messages.map((msg) {
          return msg.id == loadingMessage.id ? errorMessage : msg;
        }).toList();

        emit(state.copyWith(
          messages: updatedMessages,
          isLoading: false,
          error: error,
        ));
      },
          (response) {
        // Replace loading message with AI response
        final aiMessage = ChatMessage(
          id: loadingMessage.id,
          text: response.aiResponse,
          isUser: false,
          timestamp: DateTime.now(),
          products: response.products.isNotEmpty ? response.products : null,
          status: MessageStatus.sent,
        );

        final updatedMessages = state.messages.map((msg) {
          return msg.id == loadingMessage.id ? aiMessage : msg;
        }).toList();

        emit(state.copyWith(
          messages: updatedMessages,
          isLoading: false,
          error: null,
        ));
      },
    );
  }

  FutureOr<void> _clearChat(ClearChatEvent event, Emitter<AIChatState> emit) async {
    emit(state.copyWith(
      messages: [],
      isLoading: false,
      error: null,
    ));
  }

  FutureOr<void> _retryMessage(RetryMessageEvent event, Emitter<AIChatState> emit) async {
    // Find the error message and the user message before it
    final messages = List<ChatMessage>.from(state.messages);
    final errorMessageIndex = messages.indexWhere((msg) => msg.id == event.messageId);

    if (errorMessageIndex > 0) {
      final userMessage = messages[errorMessageIndex - 1];
      if (userMessage.isUser) {
        // Remove the error message and retry
        messages.removeAt(errorMessageIndex);
        emit(state.copyWith(messages: messages));

        // Retry the message
        add(SendMessageEvent(message: userMessage.text));
      }
    }
  }
}