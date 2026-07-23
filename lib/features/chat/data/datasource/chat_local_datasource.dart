import 'package:ftfl_practical_demo/features/chat/data/models/chat_model.dart';

class ChatLocalDatasource {
  List<ChatModel> chats() {
    return [
      ChatModel(
        image: "https://i.pravatar.cc/150?img=12",

        name: "Aanya",

        age: 25,

        message: "Can't wait to see you tonight at the cafe ☕",

        time: "2m",

        match: 92,

        online: true,

        unread: true,

        unreadCount: 2,

        typing: false,

        progress: .85,
      ),

      ChatModel(
        image: "https://i.pravatar.cc/150?img=21",

        name: "Jordan",

        age: 27,

        message: "Typing...",

        time: "Now",

        match: 86,

        online: true,

        unread: false,

        unreadCount: 0,

        typing: true,

        progress: .55,
      ),

      ChatModel(
        image: "https://i.pravatar.cc/150?img=32",

        name: "Marcus",

        age: 29,

        message: "That sounds amazing 😂",

        time: "1h",

        match: 75,

        online: false,

        unread: false,

        unreadCount: 0,

        typing: false,

        progress: .35,
      ),
    ];
  }
}
