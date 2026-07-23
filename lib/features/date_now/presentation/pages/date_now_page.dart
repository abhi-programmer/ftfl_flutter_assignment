import 'package:flutter/material.dart';
import 'package:ftfl_practical_demo/features/date_now/data/datasources/date_now_local_datasource.dart';
import 'package:ftfl_practical_demo/features/date_now/presentation/widgets/date_action_buttons.dart';
import 'package:ftfl_practical_demo/features/date_now/presentation/widgets/date_card.dart';
import 'package:ftfl_practical_demo/features/date_now/presentation/widgets/top_tab.dart';

class DateNowPage extends StatelessWidget {
  DateNowPage({super.key});

  final datasource = DateNowLocalDatasource();

  @override
  Widget build(BuildContext context) {
    final dates = datasource.getDates();

    return Scaffold(
      backgroundColor: const Color(0xffF8F7F5),

      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 15),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),

              child: Row(
                children: [
                  RichText(
                    text: const TextSpan(
                      children: [
                        TextSpan(
                          text: "Date",

                          style: TextStyle(
                            color: Colors.black,

                            fontWeight: FontWeight.bold,

                            fontSize: 30,
                          ),
                        ),

                        TextSpan(
                          text: " Now",

                          style: TextStyle(
                            color: Color(0xffFF4F87),

                            fontWeight: FontWeight.bold,

                            fontSize: 30,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const Spacer(),

                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,

                      vertical: 10,
                    ),

                    decoration: BoxDecoration(
                      color: const Color(0xffFF4F87),

                      borderRadius: BorderRadius.circular(30),
                    ),

                    child: const Row(
                      children: [
                        Icon(
                          Icons.calendar_month,

                          color: Colors.white,

                          size: 18,
                        ),

                        SizedBox(width: 8),

                        Text(
                          "My Plans",

                          style: TextStyle(
                            color: Colors.white,

                            fontWeight: FontWeight.w600,
                          ),
                        ),

                        SizedBox(width: 6),

                        CircleAvatar(
                          radius: 10,

                          backgroundColor: Colors.white,

                          child: Text(
                            "2",

                            style: TextStyle(fontSize: 11, color: Colors.pink),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 18),

            SizedBox(
              height: 42,

              child: ListView(
                scrollDirection: Axis.horizontal,

                padding: const EdgeInsets.symmetric(horizontal: 16),

                children: const [
                  TopTab(title: "Today", selected: true),

                  SizedBox(width: 10),

                  TopTab(title: "Tomorrow"),

                  SizedBox(width: 10),

                  TopTab(title: "Weekend"),
                ],
              ),
            ),

            const SizedBox(height: 18),

            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16),

                itemCount: dates.length,

                itemBuilder: (_, index) {
                  return Column(
                    children: [
                      DateCard(item: dates[index]),

                      const SizedBox(height: 18),

                      const DateActionButtons(),

                      const SizedBox(height: 25),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
