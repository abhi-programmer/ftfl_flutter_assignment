import 'package:flutter/material.dart';
import 'package:ftfl_practical_demo/features/home/presentation/widgets/interest_chip.dart';
import 'package:ftfl_practical_demo/features/home/presentation/widgets/section_title.dart';


class InterestCard extends StatelessWidget {
  const InterestCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Column(
          children: [
            const SectionTitle(title: "INTERESTS & HOBBIES"),

            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: const [
                InterestChip(icon: Icons.flight_takeoff, title: "Travel"),
            
                InterestChip(icon: Icons.coffee, title: "Coffee"),
            
                InterestChip(icon: Icons.music_note, title: "Music"),
            
                InterestChip(icon: Icons.hiking, title: "Hiking"),
            
                InterestChip(icon: Icons.camera_alt, title: "Photography"),
            
                InterestChip(icon: Icons.restaurant, title: "Food"),
            
                InterestChip(icon: Icons.movie, title: "Movies"),
            
                InterestChip(icon: Icons.book, title: "Books"),
            
                InterestChip(icon: Icons.pets, title: "Dogs"),
            
                InterestChip(
                  icon: Icons.sports_basketball,
                  title: "Basketball",
                ),
              ],
            ),
          ],
        ),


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
