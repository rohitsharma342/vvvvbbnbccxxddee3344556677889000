import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../models/post_model.dart';
import '../models/message_model.dart';
import '../models/notification_model.dart';
import '../data/static_data.dart';

class AppProvider extends ChangeNotifier {
  UserModel _currentUser = StaticData.currentUser;
  List<PostModel> _feedPosts = List.from(StaticData.posts);
  List<PostModel> _discoverPosts = List.from(StaticData.discoverPosts);
  List<UserModel> _friendSuggestions = List.from(StaticData.friendSuggestions);
  List<ConversationModel> _conversations = List.from(StaticData.conversations);
  List<NotificationModel> _notifications = List.from(StaticData.notifications);
  List<UserModel> _users = List.from(StaticData.users);
  String _searchQuery = '';
  int _currentTabIndex = 0;

  UserModel get currentUser => _currentUser;
  List<PostModel> get feedPosts => _feedPosts;
  List<PostModel> get discoverPosts => _discoverPosts;
  List<UserModel> get friendSuggestions => _friendSuggestions;
  List<ConversationModel> get conversations => _conversations;
  List<NotificationModel> get notifications => _notifications;
  List<UserModel> get users => _users;
  String get searchQuery => _searchQuery;
  int get currentTabIndex => _currentTabIndex;

  int get unreadNotificationsCount {
    return _notifications.where((n) => !n.isRead).length;
  }

  int get totalUnreadMessages {
    return _conversations.fold(0, (sum, conv) => sum + conv.unreadCount);
  }

  void setCurrentTab(int index) {
    _currentTabIndex = index;
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  List<PostModel> get filteredFeedPosts {
    if (_searchQuery.isEmpty) return _feedPosts;
    return _feedPosts.where((post) {
      return post.content.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          post.userName.toLowerCase().contains(_searchQuery.toLowerCase());
    }).toList();
  }

  List<PostModel> get filteredDiscoverPosts {
    if (_searchQuery.isEmpty) return _discoverPosts;
    return _discoverPosts.where((post) {
      return post.content.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          post.userName.toLowerCase().contains(_searchQuery.toLowerCase());
    }).toList();
  }

  List<UserModel> get filteredUsers {
    if (_searchQuery.isEmpty) return [];
    return _users.where((user) {
      return user.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          user.username.toLowerCase().contains(_searchQuery.toLowerCase());
    }).toList();
  }

  void toggleLike(String postId) {
    final feedIndex = _feedPosts.indexWhere((p) => p.id == postId);
    if (feedIndex != -1) {
      final post = _feedPosts[feedIndex];
      _feedPosts[feedIndex] = post.copyWith(
        isLiked: !post.isLiked,
        likesCount: post.isLiked ? post.likesCount - 1 : post.likesCount + 1,
      );
    }

    final discoverIndex = _discoverPosts.indexWhere((p) => p.id == postId);
    if (discoverIndex != -1) {
      final post = _discoverPosts[discoverIndex];
      _discoverPosts[discoverIndex] = post.copyWith(
        isLiked: !post.isLiked,
        likesCount: post.isLiked ? post.likesCount - 1 : post.likesCount + 1,
      );
    }
    notifyListeners();
  }

  void addComment(String postId, String content) {
    final newComment = CommentModel(
      id: 'comment_${DateTime.now().millisecondsSinceEpoch}',
      userId: _currentUser.id,
      userName: _currentUser.name,
      userImage: _currentUser.profileImage,
      content: content,
      createdAt: DateTime.now(),
    );

    final feedIndex = _feedPosts.indexWhere((p) => p.id == postId);
    if (feedIndex != -1) {
      final post = _feedPosts[feedIndex];
      final updatedComments = List<CommentModel>.from(post.comments)..add(newComment);
      _feedPosts[feedIndex] = post.copyWith(
        comments: updatedComments,
        commentsCount: post.commentsCount + 1,
      );
    }

    final discoverIndex = _discoverPosts.indexWhere((p) => p.id == postId);
    if (discoverIndex != -1) {
      final post = _discoverPosts[discoverIndex];
      final updatedComments = List<CommentModel>.from(post.comments)..add(newComment);
      _discoverPosts[discoverIndex] = post.copyWith(
        comments: updatedComments,
        commentsCount: post.commentsCount + 1,
      );
    }
    notifyListeners();
  }

  void createPost(String content, List<String> images) {
    final newPost = PostModel(
      id: 'post_${DateTime.now().millisecondsSinceEpoch}',
      userId: _currentUser.id,
      userName: _currentUser.name,
      userImage: _currentUser.profileImage,
      content: content,
      images: images,
      createdAt: DateTime.now(),
      comments: [],
    );
    _feedPosts.insert(0, newPost);
    notifyListeners();
  }

  void sendFriendRequest(String userId) {
    final userIndex = _users.indexWhere((u) => u.id == userId);
    if (userIndex != -1) {
      _users[userIndex] = _users[userIndex].copyWith(hasPendingRequest: true);
    }

    final suggestionIndex = _friendSuggestions.indexWhere((u) => u.id == userId);
    if (suggestionIndex != -1) {
      _friendSuggestions[suggestionIndex] = _friendSuggestions[suggestionIndex].copyWith(hasPendingRequest: true);
    }
    notifyListeners();
  }

  void acceptFriendRequest(String notificationId, String userId) {
    final notifIndex = _notifications.indexWhere((n) => n.id == notificationId);
    if (notifIndex != -1) {
      _notifications.removeAt(notifIndex);
    }

    final userIndex = _users.indexWhere((u) => u.id == userId);
    if (userIndex != -1) {
      _users[userIndex] = _users[userIndex].copyWith(
        isFriend: true,
        hasPendingRequest: false,
      );
    }
    notifyListeners();
  }

  void declineFriendRequest(String notificationId) {
    final notifIndex = _notifications.indexWhere((n) => n.id == notificationId);
    if (notifIndex != -1) {
      _notifications.removeAt(notifIndex);
    }
    notifyListeners();
  }

  void markNotificationAsRead(String notificationId) {
    final index = _notifications.indexWhere((n) => n.id == notificationId);
    if (index != -1) {
      _notifications[index] = _notifications[index].copyWith(isRead: true);
      notifyListeners();
    }
  }

  void sendMessage(String conversationId, String content) {
    final index = _conversations.indexWhere((c) => c.id == conversationId);
    if (index != -1) {
      final newMessage = MessageModel(
        id: 'msg_${DateTime.now().millisecondsSinceEpoch}',
        senderId: _currentUser.id,
        content: content,
        timestamp: DateTime.now(),
      );
      final updatedMessages = List<MessageModel>.from(_conversations[index].messages)..add(newMessage);
      _conversations[index] = _conversations[index].copyWith(
        messages: updatedMessages,
        lastMessage: content,
        lastMessageTime: DateTime.now(),
      );
      notifyListeners();
    }
  }

  PostModel? getPostById(String postId) {
    try {
      return _feedPosts.firstWhere((p) => p.id == postId);
    } catch (_) {
      try {
        return _discoverPosts.firstWhere((p) => p.id == postId);
      } catch (_) {
        return null;
      }
    }
  }

  UserModel? getUserById(String userId) {
    if (userId == _currentUser.id) return _currentUser;
    try {
      return _users.firstWhere((u) => u.id == userId);
    } catch (_) {
      return null;
    }
  }

  ConversationModel? getConversationById(String conversationId) {
    try {
      return _conversations.firstWhere((c) => c.id == conversationId);
    } catch (_) {
      return null;
    }
  }

  List<PostModel> getUserPosts(String userId) {
    return [..._feedPosts, ..._discoverPosts].where((p) => p.userId == userId).toList();
  }

  List<UserModel> getUserFriends(String userId) {
    return _users.where((u) => u.isFriend).toList();
  }
}