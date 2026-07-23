import 'package:flutter/material.dart';

import 'profile_info_tile.dart';

class BasicsSection extends StatelessWidget {
  const BasicsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          const Text(
            "THE BASICS",
            style: TextStyle(
              color: Color(0xffD66A8B),
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.8,
            ),
          ),

          const SizedBox(height: 14),

          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(.05),
                  blurRadius: 12,
                )
              ],
            ),
            child: const Column(
              children: [

                ProfileInfoTile(
                  icon: Icons.cake_outlined,
                  title: "Age",
                  value: "21 Years Old",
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
                  title: "Lives In",
                  value: "Koregaon Park",
                  subtitle: "Pune, Maharashtra",
                ),

                Divider(height: 1),

                ProfileInfoTile(
                  icon: Icons.favorite_border,
                  title: "Love Language",
                  value: "Compliment",
                  subtitle: "Words of affirmation",
                ),

                Divider(height: 1),

                ProfileInfoTile(
                  icon: Icons.temple_hindu,
                  title: "Religion",
                  value: "Hindu-Marathi",
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}