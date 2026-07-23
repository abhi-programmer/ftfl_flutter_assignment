import 'package:flutter/material.dart';
import 'package:ftfl_practical_demo/features/home/presentation/widgets/common_profile_card.dart';
import 'package:ftfl_practical_demo/features/home/presentation/widgets/profile_info_tile.dart';
import 'package:ftfl_practical_demo/features/home/presentation/widgets/section_title.dart';



class BasicsCard extends StatelessWidget {
  const BasicsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Column(
          children: [
        
            const SectionTitle(
              title: "The Basics",
            ),
        
            CommonProfileCard(
              child: Column(
                children: const [
        
                  ProfileInfoTile(
                    icon: Icons.cake_outlined,
                    title: "Age",
                    value: "21 years old",
                    subtitle: "19 Feb 1999",
                  ),
        
                  Divider(height: 1),
        
                  ProfileInfoTile(
                    icon: Icons.height,
                    title: "Height",
                    value: "5'5\" (165 cm)",
                  ),
        
                  Divider(height: 1),
        
                  ProfileInfoTile(
                    icon: Icons.location_on_outlined,
                    title: "Lives in",
                    value: "Koregaon Park",
                    subtitle: "Pune, Maharashtra",
                  ),
        
                  Divider(height: 1),
        
                  ProfileInfoTile(
                    icon: Icons.favorite_border,
                    title: "Love language",
                    value: "Compliment",
                    subtitle: "Words of affirmation",
                  ),
        
                  Divider(height: 1),
        
                  ProfileInfoTile(
                    icon: Icons.temple_hindu,
                    title: "Religion",
                    value: "Hindu-Marathi",
                  ),
        
                  Divider(height: 1),
        
                  ProfileInfoTile(
                    icon: Icons.favorite_outline,
                    title: "Interested in",
                    value: "Women • Dating",
                  ),
        
                  Divider(height: 1),
        
                  ProfileInfoTile(
                    icon: Icons.auto_awesome,
                    title: "Zodiac",
                    value: "Scorpio",
                    subtitle: "Loyal • Passionate • Intuitive",
                  ),
        
                  Divider(height: 1),
        
                  ProfileInfoTile(
                    icon: Icons.translate,
                    title: "Mother tongue",
                    value: "Marathi",
                  ),
        
                  Divider(height: 1),
        
                  ProfileInfoTile(
                    icon: Icons.call_outlined,
                    title: "Communication style",
                    value: "Phone calls over texts",
                  ),
                ],
              ),
            ),
          ],
        ),
      const SizedBox(height: 8),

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
                  child: Text(
                    "🌹",
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              ),
            )
      ],
    );
  }
}