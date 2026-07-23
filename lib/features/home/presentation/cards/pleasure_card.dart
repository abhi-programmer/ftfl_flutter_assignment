import 'package:flutter/material.dart';
import 'package:ftfl_practical_demo/features/home/presentation/widgets/common_profile_card.dart';
import 'package:ftfl_practical_demo/features/home/presentation/widgets/section_title.dart';


class PleasureCard extends StatelessWidget {
  final String title;
  final String answer;

  const PleasureCard({
    super.key,
    required this.title,
    required this.answer,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SectionTitle(
          title: "My Simple Pleasures",
        ),

        CommonProfileCard(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xffFFF3F7),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Text(
                  title,
                  style: const TextStyle(
                    color: Color(0xffE35A8C),
                    fontWeight: FontWeight.w700,
                    fontSize: 12,
                  ),
                ),
              ),

              const SizedBox(height: 18),

              Text(
                answer,
                style: const TextStyle(
                  fontSize: 22,
                  height: 1.45,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 28),

              Row(
                children: [

                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: const Color(0xffFFF3F7),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: const Center(
                      child: Text(
                        "🌹",
                        style: TextStyle(fontSize: 22),
                      ),
                    ),
                  ),

                  const Spacer(),

                  Icon(
                    Icons.favorite_border,
                    color: Colors.grey.shade400,
                  ),
                ],
              )
            ],
          ),
        ),
      ],
    );
  }
}