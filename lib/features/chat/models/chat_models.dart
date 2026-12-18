class ConversationModel {
  final String id;
  final String peerName;
  final String peerInitial;
  final String listingTitle;
  final String listingPrice;
  final String lastMessage;
  final String lastMessageTime;
  final int unreadCount;

  const ConversationModel({
    required this.id,
    required this.peerName,
    required this.peerInitial,
    required this.listingTitle,
    required this.listingPrice,
    required this.lastMessage,
    required this.lastMessageTime,
    this.unreadCount = 0,
  });
}

class MessageModel {
  final String id;
  final String conversationId;
  final String text;
  final String time;
  final bool isMe;
  final bool isRead;

  const MessageModel({
    required this.id,
    required this.conversationId,
    required this.text,
    required this.time,
    required this.isMe,
    this.isRead = false,
  });
}

class NotificationModel {
  final String id;
  final String title;
  final String subtitle;
  final String time;
  final String initial;
  final String? conversationId;
  bool isRead;

  NotificationModel({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.time,
    required this.initial,
    this.conversationId,
    this.isRead = false,
  });
}
