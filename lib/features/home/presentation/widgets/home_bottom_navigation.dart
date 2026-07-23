import 'package:flutter/material.dart';
import 'package:ftfl_practical_demo/features/home/presentation/widgets/bottom_nav_item.dart';

class HomeBottomNavigation extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onChanged;

  const HomeBottomNavigation({
    super.key,
    required this.currentIndex,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        child: Container(
          height: 78,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(.08),
                blurRadius: 25,
                offset: const Offset(0, 10),
              )
            ],
          ),
          child: Row(
            children: [
              BottomNavItem(
                icon: Icons.home_outlined,
                title: "Home",
                selected: currentIndex == 0,
                onTap: () => onChanged(0),
              ),

              BottomNavItem(
                icon: Icons.play_circle_outline,
                title: "Date Now",
                selected: currentIndex == 1,
                onTap: () => onChanged(1),
              ),

              BottomNavItem(
                icon: Icons.favorite_border,
                title: "Admires",
                selected: currentIndex == 2,
                onTap: () => onChanged(2),
              ),

              BottomNavItem(
                icon: Icons.chat_bubble_outline,
                title: "Chat",
                selected: currentIndex == 3,
                onTap: () => onChanged(3),
              ),

              BottomNavItem(
                icon: Icons.event,
                title: "Events",
                selected: currentIndex == 4,
                onTap: () => onChanged(4),
              ),
            ],
          ),
        ),
      ),
    );
  }
}