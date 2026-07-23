import 'package:flutter/material.dart';
import 'package:ftfl_practical_demo/features/chat/presentation/pages/chat_page.dart';
import 'package:ftfl_practical_demo/features/date_now/presentation/pages/date_now_page.dart';
import 'package:ftfl_practical_demo/features/home/presentation/screens/home_screen.dart';
import 'package:ftfl_practical_demo/features/home/presentation/widgets/home_bottom_navigation.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int currentIndex = 0;

  late final List<Widget> pages;

  @override
  void initState() {
    super.initState();

    pages = [
      const HomeScreen(),
      DateNowPage(),
      Text("Admires"),
      ChatPage(),
      Text("Profile"),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[currentIndex],

      bottomNavigationBar: HomeBottomNavigation(
        currentIndex: currentIndex,
        onChanged: (index) {
          setState(() {
            currentIndex = index;
          });
        },
      ),
    );
  }
}
