import 'package:flutter/material.dart';
import 'package:ftfl_practical_demo/features/compliment_ideas/data/compliment_idea_dummy.dart';
import 'package:ftfl_practical_demo/features/compliment_ideas/domain/entities/compliment_idea_entity.dart';
import 'package:ftfl_practical_demo/features/compliment_ideas/presentation/widgets/compliment_card.dart';
import 'package:ftfl_practical_demo/features/compliment_ideas/presentation/widgets/compliment_category_chip.dart';
import 'package:ftfl_practical_demo/features/compliment_ideas/presentation/widgets/compliment_header_idea.dart';
import 'package:ftfl_practical_demo/features/compliment_ideas/presentation/widgets/use_compliment_button.dart';
import 'package:ftfl_practical_demo/features/home/presentation/widgets/compliment_header.dart';

class ComplimentIdeasPage extends StatefulWidget {
  const ComplimentIdeasPage({super.key});

  @override
  State<ComplimentIdeasPage> createState() => _ComplimentIdeasPageState();
}

class _ComplimentIdeasPageState extends State<ComplimentIdeasPage> {
  int selectedCategory = 0;

  int selectedCard = -1;

  List<ComplimentEntity> get compliments {
    final category = ComplimentDummyData.categories[selectedCategory];

    return ComplimentDummyData.compliments
        .where((e) => e.category == category)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF8F6F4),

      body: Column(
        children: [
          /// Header
          const ComplimentHeaderIdea(),

          const SizedBox(height: 18),

          /// Categories
          SizedBox(
            height: 38,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              scrollDirection: Axis.horizontal,
              itemCount: ComplimentDummyData.categories.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                return ComplimentCategoryChip(
                  title: ComplimentDummyData.categories[index],

                  isSelected: selectedCategory == index,

                  onTap: () {
                    setState(() {
                      selectedCategory = index;
                      selectedCard = -1;
                    });
                  },
                );
              },
            ),
          ),

          const SizedBox(height: 18),

          /// Compliment List
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16),

              itemCount: compliments.length,

              separatorBuilder: (_, __) => const SizedBox(height: 12),

              itemBuilder: (context, index) {
                final item = compliments[index];

                return ComplimentCard(
                  compliment: item.compliment,

                  isSelected: selectedCard == index,

                  onTap: () {
                    setState(() {
                      selectedCard = index;
                    });
                  },
                );
              },
            ),
          ),

          /// Bottom Button
          AnimatedSlide(
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeOut,
            offset: selectedCard == -1 ? const Offset(0, 1) : Offset.zero,
            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 250),
              opacity: selectedCard == -1 ? 0 : 1,
              child: SafeArea(
                top: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
                  child: selectedCard == -1
                      ? const SizedBox.shrink()
                      : UseComplimentButton(
                          onTap: () {
                            Navigator.pop(
                              context,
                              compliments[selectedCard].compliment,
                            );
                            Navigator.pop(context); 
                          },
                        ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
