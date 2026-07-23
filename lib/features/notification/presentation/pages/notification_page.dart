import 'package:flutter/material.dart';
import 'package:ftfl_practical_demo/core/constants/app_colors.dart';
import 'package:ftfl_practical_demo/features/notification/data/datasource/notification_local_datasource.dart';
import 'package:ftfl_practical_demo/features/notification/presentation/widgets/notification_card.dart';


class NotificationPage extends StatelessWidget {

  NotificationPage({super.key});

  final datasource = NotificationLocalDatasource();

  @override
  Widget build(BuildContext context) {

    final list = datasource.getNotifications();

    return Scaffold(

      backgroundColor: AppColors.background,

      appBar: AppBar(

        backgroundColor: AppColors.background,

        elevation: 0,

        leading: const BackButton(),

        titleSpacing: 0,

        title: Column(

          crossAxisAlignment: CrossAxisAlignment.start,

          children: const [

            Text(

              "Notifications",

              style: TextStyle(

                color: Colors.black,

                fontWeight: FontWeight.bold,

                fontSize: 22,

              ),

            ),

            SizedBox(height: 2),

            Text(

              "New updates",

              style: TextStyle(

                fontSize: 13,

                color: Colors.grey,

              ),

            ),

          ],

        ),

        actions: const [

          Center(

            child: Padding(

              padding: EdgeInsets.only(right: 18),

              child: Text(

                "Mark all read",

                style: TextStyle(

                  color: AppColors.primary,

                  fontWeight: FontWeight.w600,

                ),

              ),

            ),

          )

        ],

      ),

      body: Column(

        children: [

          const SizedBox(height: 10),

          SizedBox(

            height: 38,

            child: ListView(

              padding: const EdgeInsets.symmetric(horizontal: 16),

              scrollDirection: Axis.horizontal,

              children: const [

                FilterChipWidget(

                  title: "All",

                  selected: true,

                ),

                SizedBox(width: 10),

                FilterChipWidget(title: "Likes & Roses"),

                SizedBox(width: 10),

                FilterChipWidget(title: "Matches"),

                SizedBox(width: 10),

                FilterChipWidget(title: "Gifts"),

                SizedBox(width: 10),

                FilterChipWidget(title: "Dates"),

              ],

            ),

          ),

          const Padding(

            padding: EdgeInsets.only(

                left: 20,

                top: 20,

                bottom: 10),

            child: Align(

              alignment: Alignment.centerLeft,

              child: Text(

                "TODAY",

                style: TextStyle(

                  fontWeight: FontWeight.bold,

                  color: Colors.grey,

                ),

              ),

            ),

          ),

          Expanded(

            child: ListView.builder(

              padding: const EdgeInsets.symmetric(horizontal: 16),

              itemCount: list.length,

              itemBuilder: (_, index){

                return NotificationCard(

                  item: list[index],

                );

              },

            ),

          )

        ],

      ),

    );

  }

}

class FilterChipWidget extends StatelessWidget {

  final String title;

  final bool selected;

  const FilterChipWidget({

    super.key,

    required this.title,

    this.selected=false,

  });

  @override
  Widget build(BuildContext context) {

    return Container(

      padding: const EdgeInsets.symmetric(

          horizontal: 18,

          vertical: 8),

      decoration: BoxDecoration(

        color: selected
            ? Colors.black
            : Colors.white,

        borderRadius: BorderRadius.circular(30),

      ),

      child: Text(

        title,

        style: TextStyle(

          color: selected
              ? Colors.white
              : Colors.black,

          fontWeight: FontWeight.w500,

        ),

      ),

    );

  }

}