class PostModel {
  final String id;
  final String userId;
  final String userName;
  final String userImage;
  final String content;
  final List<String> images;
  final DateTime createdAt;
  int likesCount;
  int commentsCount;
  int sharesCount;
  bool isLiked;
  List<CommentModel> comments;

  PostModel({
    required this.id,
    required this.userId,
    required this.userName,
    required this.userImage,
    required this.content,
    this.images = const [],
    required this.createdAt,
    this.likesCount = 0,
    this.commentsCount = 0,
    this.sharesCount = 0,
    this.isLiked = false,
    this.comments = const [],
  });

  PostModel copyWith({
    String? id,
    String? userId,
    String? userName,
    String? userImage,
    String? content,
    List<String>? images,
    DateTime? createdAt,
    int? likesCount,
    int? commentsCount,
    int? sharesCount,
    bool? isLiked,
    List<CommentModel>? comments,
  }) {
    return PostModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      userName: userName ?? this.userName,
      userImage: userImage ?? this.userImage,
      content: content ?? this.content,
      images: images ?? this.images,
      createdAt: createdAt ?? this.createdAt,
      likesCount: likesCount ?? this.likesCount,
      commentsCount: commentsCount ?? this.commentsCount,
      sharesCount: sharesCount ?? this.sharesCount,
      isLiked: isLiked ?? this.isLiked,
      comments: comments ?? this.comments,
    );
  }
}

class CommentModel {
  final String id;
  final String userId;
  final String userName;
  final String userImage;
  final String content;
  final DateTime createdAt;

  CommentModel({
    required this.id,
    required this.userId,
    required this.userName,
    required this.userImage,
    required this.content,
    required this.createdAt,
  });
}