

import 'package:ftfl_practical_demo/features/date_now/data/models/date_now_model.dart';

class DateNowLocalDatasource {

  List<DateNowModel> getDates(){

    return [

      DateNowModel(

        image:
        "https://images.unsplash.com/photo-1517248135467-4c7edcad34c4",

        title:
        "Pasta & Honest Chats",

        subtitle:
        "Foodie looking for a dinner buddy 🍝",

        location:
        "Olive Bar, Mahalaxmi",

        distance:
        3.4,

        time:
        "8:30 PM",

        type:
        "Dinner",

        match:
        88,

        partnerName:
        "Ananya",

        age:
        25,

        gender:
        "she/her",

        bio:
        "Foodie",

      )

    ];

  }

}