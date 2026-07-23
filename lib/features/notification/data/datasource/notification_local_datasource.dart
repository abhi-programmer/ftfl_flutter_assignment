

import 'package:ftfl_practical_demo/features/notification/data/models/notification_model.dart';

class NotificationLocalDatasource {

  List<NotificationModel> getNotifications(){

    return [

      NotificationModel(

        image:
        "https://i.pravatar.cc/150?img=11",

        title:
        "Dev, 27 sent you a Rose 🌹",

        subtitle:
        "You're trekking photos sold me — let's swap trail stories.",

        time:
        "12 min ago",

        button:
        "View profile",

        unread:
        true,

      ),

      NotificationModel(

        image:
        "https://i.pravatar.cc/150?img=14",

        title:
        "Arjun, 28 complimented your About",

        subtitle:
        "Equally driven and equally curious — that line got me",

        time:
        "35 min ago",

        button:
        "",

        unread:
        false,

      ),

      NotificationModel(

        image:
        "https://i.pravatar.cc/150?img=19",

        title:
        "It's a match with Anaya, 25",

        subtitle:
        "You both liked each other. Say hello before the spark fades.",

        time:
        "40 min ago",

        button:
        "Send a message",

        unread:
        true,

      ),

      NotificationModel(

        image:
        "https://i.pravatar.cc/150?img=32",

        title:
        "Elena, 23 sent you a message",

        subtitle:
        "Haha okay that café pick was elite. When are you free?",

        time:
        "1 hr ago",

        button:
        "",

        unread:
        true,

      ),

      NotificationModel(

        image:
        "https://i.pravatar.cc/150?img=42",

        title:
        "Kabir approved your date request",

        subtitle:
        "Coffee at Blue Tokai • Today 7 PM • Koregaon Park",

        time:
        "2 hr ago",

        button:
        "Open Chat",

        unread:
        true,

      ),

    ];

  }

}