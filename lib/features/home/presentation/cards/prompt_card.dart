import 'package:flutter/material.dart';
import 'package:ftfl_practical_demo/features/home/data/models/compliment_sheet_type.dart';
import 'package:ftfl_practical_demo/features/home/presentation/screens/bottomsheet/compliment_bottom_sheet.dart';
import 'package:ftfl_practical_demo/features/home/presentation/widgets/common_profile_card.dart';

class PromptCard extends StatelessWidget {
  final String title;
  final String answer;

  const PromptCard({super.key, required this.title, required this.answer});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 24),
      child: CommonProfileCard(
        padding: const EdgeInsets.fromLTRB(18, 18, 18, 18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                color: Color(0xffD46C8A),
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),

            const SizedBox(height: 14),

            Text(
              answer,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                height: 1.45,
              ),
            ),

            const SizedBox(height: 20),

            Align(
              alignment: Alignment.bottomLeft,
              child: GestureDetector(
                onTap: () {
                  showComplimentBottomSheet(
                    context: context,
                    type: ComplimentSheetType.prompt,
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
      ),
    );
  }
}
