import 'package:ftfl_practical_demo/features/notification/domain/entities/notification_entities.dart';



class NotificationModel extends NotificationEntity {

  NotificationModel({

    required super.image,

    required super.title,

    required super.subtitle,

    required super.time,

    required super.button,

    required super.unread,

  });

}