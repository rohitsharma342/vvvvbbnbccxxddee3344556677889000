enum NotificationType {
  friendRequest,
  friendAccepted,
  like,
  comment,
  mention,
}

class NotificationModel {
  final String id;
  final NotificationType type;
  final String userId;
  final String userName;
  final String userImage;
  final String message;
  final DateTime createdAt;
  final bool isRead;
  final String? relatedPostId;

  NotificationModel({
    required this.id,
    required this.type,
    required this.userId,
    required this.userName,
    required this.userImage,
    required this.message,
    required this.createdAt,
    this.isRead = false,
    this.relatedPostId,
  });

  NotificationModel copyWith({
    String? id,
    NotificationType? type,
    String? userId,
    String? userName,
    String? userImage,
    String? message,
    DateTime? createdAt,
    bool? isRead,
    String? relatedPostId,
  }) {
    return NotificationModel(
      id: id ?? this.id,
      type: type ?? this.type,
      userId: userId ?? this.userId,
      userName: userName ?? this.userName,
      userImage: userImage ?? this.userImage,
      message: message ?? this.message,
      createdAt: createdAt ?? this.createdAt,
      isRead: isRead ?? this.isRead,
      relatedPostId: relatedPostId ?? this.relatedPostId,
    );
  }
}