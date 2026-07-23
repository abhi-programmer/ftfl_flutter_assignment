import 'package:flutter/material.dart';
import 'package:ftfl_practical_demo/features/home/data/models/compliment_sheet_type.dart';
import 'package:ftfl_practical_demo/features/home/presentation/screens/bottomsheet/compliment_bottom_sheet.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "ABOUT",
            style: TextStyle(
              color: Color(0xffD66A8B),
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.8,
            ),
          ),

          const SizedBox(height: 14),

          Text(
            "Building products by day, planning my next trek by night. Looking for someone equally driven and curious.",
            style: TextStyle(
              color: Colors.black.withValues(alpha: 0.7),
              fontSize: 14,
              height: 1.6,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),

          Align(
            alignment: Alignment.bottomRight,
            child: GestureDetector(
              onTap: () {
                showComplimentBottomSheet(
                  context: context,
                  type: ComplimentSheetType.about,
                );
              },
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
          ),
        ],
      ),
    );
  }
}
