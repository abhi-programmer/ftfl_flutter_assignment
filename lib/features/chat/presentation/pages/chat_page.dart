import 'package:flutter/material.dart';
import 'package:ftfl_practical_demo/core/constants/app_assets.dart';
import 'package:ftfl_practical_demo/features/chat/data/datasource/chat_local_datasource.dart';
import 'package:ftfl_practical_demo/features/chat/presentation/pages/message_details_page.dart';
import 'package:ftfl_practical_demo/features/chat/presentation/widgets/chat_filter_chip.dart';
import 'package:ftfl_practical_demo/features/chat/presentation/widgets/message_card.dart';
import 'package:ftfl_practical_demo/features/chat/presentation/widgets/new_match_avatar.dart';
import 'package:ftfl_practical_demo/features/chat/presentation/widgets/search_bar.dart';

class ChatPage extends StatelessWidget {
  ChatPage({super.key});

  final datasource = ChatLocalDatasource();
  final searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final chats = datasource.chats();

    return Scaffold(
      backgroundColor: const Color(0xffF7F7F4),

      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 15),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18),

              child: Row(
                children: [
                  const Text(
                    "Messages",

                    style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                  ),

                  const Spacer(),

                  CircleAvatar(
                    radius: 22,

                    backgroundColor: Colors.white,

                    child: Icon(Icons.settings),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 18),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18),

              child: ChatSearchBar(controller: searchController,),
            ),

            const SizedBox(height: 20),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 18),

              child: Row(
                children: [
                  Text(
                    "NEW MATCHES",

                    style: TextStyle(
                      color: Colors.pink,

                      fontWeight: FontWeight.bold,

                      fontSize: 12,
                    ),
                  ),

                  Spacer(),

                  Text("See all →"),
                ],
              ),
            ),

            const SizedBox(height: 15),

            SizedBox(
              height: 110,

              child: ListView(
                scrollDirection: Axis.horizontal,

                children: const [
                  SizedBox(width: 18),

                  NewMatchAvatar(
                    name: "Sarah",
                    image: AppAssets.profile1,
                    badge: 2,
                  ),

                  NewMatchAvatar(
                    name: "Ariya",
                    image: AppAssets.profile1,
                  ),

                  NewMatchAvatar(
                    name: "Liam",
                    image: AppAssets.profile1,
                  ),

                  NewMatchAvatar(
                    name: "Chloe",
                    image: AppAssets.profile1,
                  ),

                  NewMatchAvatar(
                    name: "Dev",
                    image: AppAssets.profile1,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            SizedBox(
              height: 42,

              child: ListView(
                scrollDirection: Axis.horizontal,

                children: const [
                  SizedBox(width: 18),

                  ChatFilterChip(title: "All", selected: true),

                  ChatFilterChip(title: "Unread"),

                  ChatFilterChip(title: "Online"),

                  ChatFilterChip(title: "Nearby"),

                  ChatFilterChip(title: "Date"),
                ],
              ),
            ),

            const SizedBox(height: 16),

            Expanded(
              child: ListView.builder(
                itemCount: chats.length,

                itemBuilder: (_, index) {
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => MessageDetailsPage(),
                        ),
                      );
                    },
                    child: MessageCard(item: chats[index]));
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
