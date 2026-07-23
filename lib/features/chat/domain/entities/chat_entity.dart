class ChatEntity {

  final String image;

  final String name;

  final int age;

  final String message;

  final String time;

  final int match;

  final bool online;

  final bool unread;

  final int unreadCount;

  final bool typing;

  final double progress;

  const ChatEntity({

    required this.image,

    required this.name,

    required this.age,

    required this.message,

    required this.time,

    required this.match,

    required this.online,

    required this.unread,

    required this.unreadCount,

    required this.typing,

    required this.progress,

  });

}