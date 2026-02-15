class ConversationModel {
  final String id;
  final String recipientId;
  final String recipientName;
  final String recipientImage;
  final String lastMessage;
  final DateTime lastMessageTime;
  final int unreadCount;
  final List<MessageModel> messages;

  ConversationModel({
    required this.id,
    required this.recipientId,
    required this.recipientName,
    required this.recipientImage,
    required this.lastMessage,
    required this.lastMessageTime,
    this.unreadCount = 0,
    this.messages = const [],
  });

  ConversationModel copyWith({
    String? id,
    String? recipientId,
    String? recipientName,
    String? recipientImage,
    String? lastMessage,
    DateTime? lastMessageTime,
    int? unreadCount,
    List<MessageModel>? messages,
  }) {
    return ConversationModel(
      id: id ?? this.id,
      recipientId: recipientId ?? this.recipientId,
      recipientName: recipientName ?? this.recipientName,
      recipientImage: recipientImage ?? this.recipientImage,
      lastMessage: lastMessage ?? this.lastMessage,
      lastMessageTime: lastMessageTime ?? this.lastMessageTime,
      unreadCount: unreadCount ?? this.unreadCount,
      messages: messages ?? this.messages,
    );
  }
}

class MessageModel {
  final String id;
  final String senderId;
  final String content;
  final DateTime timestamp;
  final bool isRead;

  MessageModel({
    required this.id,
    required this.senderId,
    required this.content,
    required this.timestamp,
    this.isRead = false,
  });
}