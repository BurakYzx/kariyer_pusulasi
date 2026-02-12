import '../models/chat_message.dart';

abstract interface class MessageService {
  Future<List<ChatMessage>> getMessages();
  Future<void> sendMessage(String text);
}

class LocalMessageService implements MessageService {
  final List<ChatMessage> _messages = const [];

  @override
  Future<List<ChatMessage>> getMessages() async => _messages;

  @override
  Future<void> sendMessage(String text) async {
    // Placeholder for future AI/API integration.
  }
}
