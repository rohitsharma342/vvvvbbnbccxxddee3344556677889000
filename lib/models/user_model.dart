class UserModel {
  final String id;
  final String name;
  final String username;
  final String bio;
  final String profileImage;
  final int friendsCount;
  final int postsCount;
  final bool isFriend;
  final bool hasPendingRequest;

  UserModel({
    required this.id,
    required this.name,
    required this.username,
    required this.bio,
    required this.profileImage,
    required this.friendsCount,
    required this.postsCount,
    this.isFriend = false,
    this.hasPendingRequest = false,
  });

  UserModel copyWith({
    String? id,
    String? name,
    String? username,
    String? bio,
    String? profileImage,
    int? friendsCount,
    int? postsCount,
    bool? isFriend,
    bool? hasPendingRequest,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      username: username ?? this.username,
      bio: bio ?? this.bio,
      profileImage: profileImage ?? this.profileImage,
      friendsCount: friendsCount ?? this.friendsCount,
      postsCount: postsCount ?? this.postsCount,
      isFriend: isFriend ?? this.isFriend,
      hasPendingRequest: hasPendingRequest ?? this.hasPendingRequest,
    );
  }
}