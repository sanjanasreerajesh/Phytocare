/// A single message in the AI chat conversation.
class ChatMessageModel {
  final String text;
  final bool isUser;
  final String time;

  const ChatMessageModel({
    required this.text,
    required this.isUser,
    required this.time,
  });
}
