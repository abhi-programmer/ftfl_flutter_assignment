import 'package:flutter/material.dart';
import 'package:ftfl_practical_demo/features/home/presentation/widgets/common_profile_card.dart';
import 'package:ftfl_practical_demo/features/home/presentation/widgets/profile_info_tile.dart';
import 'package:ftfl_practical_demo/features/home/presentation/widgets/section_title.dart';



class LifestyleCard extends StatelessWidget {
  const LifestyleCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Column(
          children: [
        
            const SectionTitle(
              title: "Lifestyle",
            ),
        
            CommonProfileCard(
              child: Column(
                children: const [
        
                  ProfileInfoTile(
                    icon: Icons.local_bar_outlined,
                    title: "Drinking",
                    value: "Occasionally",
                  ),
        
                  Divider(height: 1),
        
                  ProfileInfoTile(
                    icon: Icons.smoke_free,
                    title: "Smoking",
                    value: "Never",
                  ),
        
                  Divider(height: 1),
        
                  ProfileInfoTile(
                    icon: Icons.fitness_center,
                    title: "Workout",
                    value: "5 times a week",
                  ),
        
                  Divider(height: 1),
        
                  ProfileInfoTile(
                    icon: Icons.bedtime_outlined,
                    title: "Sleep Schedule",
                    value: "Night Owl",
                  ),
        
                  Divider(height: 1),
        
                  ProfileInfoTile(
                    icon: Icons.restaurant,
                    title: "Food Preference",
                    value: "Vegetarian",
                  ),
        
                  Divider(height: 1),
        
                  ProfileInfoTile(
                    icon: Icons.pets,
                    title: "Pets",
                    value: "Dog Lover",
                  ),
        
                  Divider(height: 1),
        
                  ProfileInfoTile(
                    icon: Icons.travel_explore,
                    title: "Travel",
                    value: "3-4 Trips / Year",
                  ),
        
                ],
              ),
            ),
          ],
        ),
      SizedBox(height: 8),
      Align(
          alignment: Alignment.bottomRight,
          child: Container(
            height: 34,
            width: 34,
            decoration: BoxDecoration(
              color: const Color(0xffFFF5F7),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Center(
              child: Text("🌹", style: TextStyle(fontSize: 18)),
            ),
          ),
        ),
      ],
    );
  }
}