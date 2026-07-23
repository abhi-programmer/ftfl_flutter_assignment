import 'package:flutter/material.dart';
import 'package:ftfl_practical_demo/features/home/presentation/widgets/common_profile_card.dart';
import 'package:ftfl_practical_demo/features/home/presentation/widgets/profile_info_tile.dart';
import 'package:ftfl_practical_demo/features/home/presentation/widgets/section_title.dart';



class CareerCard extends StatelessWidget {
  const CareerCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [

        const SectionTitle(
          title: "Career & Ambition",
        ),

        CommonProfileCard(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Column(
            children: [

              const ProfileInfoTile(
                icon: Icons.school_outlined,
                title: "Education",
                value: "NIFT Pune",
                subtitle: "B.Des Fashion Design • 3rd year",
              ),

              const Divider(height: 1),

              const ProfileInfoTile(
                icon: Icons.work_outline,
                title: "Work as",
                value: "Fashion Designer",
                subtitle: "Freelance • 2 yrs exp",
              ),

              const Divider(height: 1),

              const ProfileInfoTile(
                icon: Icons.auto_graph_outlined,
                title: "Work style",
                value: "Creative • Hybrid",
              ),

              const Divider(height: 1),

              const ProfileInfoTile(
                icon: Icons.trending_up,
                title: "Ambition level",
                value: "HIGHLY DRIVEN",
              ),

              const SizedBox(height: 22),

              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 18),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "HER BIG DREAM",
                    style: TextStyle(
                      color: Color(0xffD46C8A),
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 2,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 14),

              const Padding(
                padding: EdgeInsets.fromLTRB(18, 0, 18, 22),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Launch her own sustainable Indian fashion label — handcrafted, slow fashion made with heart.\nAlso wants to travel every fashion capital before 30.",
                    style: TextStyle(
                      fontSize: 16,
                      height: 1.6,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}