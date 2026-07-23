import 'package:flutter/material.dart';
import 'package:ftfl_practical_demo/features/home/domain/entities/user_entity.dart';


import 'home_card.dart';
import 'swipe_card.dart';

class SwipeCardStack extends StatefulWidget {
  final List<UserEntity> users;

  const SwipeCardStack({
    super.key,
    required this.users,
  });

  @override
  State<SwipeCardStack> createState() => _SwipeCardStackState();
}

class _SwipeCardStackState extends State<SwipeCardStack> {
  late List<UserEntity> cards;

  @override
  void initState() {
    super.initState();
    cards = List<UserEntity>.from(widget.users);
  }

  @override
  void didUpdateWidget(covariant SwipeCardStack oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.users != widget.users) {
      cards = List<UserEntity>.from(widget.users);
    }
  }

  void _removeTopCard() {
    if (cards.isEmpty) return;

    setState(() {
      final user = cards.removeAt(0);

      // Infinite Swipe
      cards.add(user);
    });
  }

  @override
  Widget build(BuildContext context) {
    if (cards.isEmpty) {
      return const Center(
        child: Text("No Users Found"),
      );
    }

    final visibleCards = cards.take(3).toList();

    return Stack(
      clipBehavior: Clip.none,
      children: List.generate(
        visibleCards.length,
        (index) {
          final reverseIndex = visibleCards.length - 1 - index;

          final user = visibleCards[reverseIndex];

          double scale = 1;
          double top = 0;
          double horizontal = 0;
          double opacity = 1;

          switch (reverseIndex) {
            case 0:
              scale = 1;
              top = 0;
              horizontal = 0;
              opacity = 1;
              break;

            case 1:
              scale = .96;
              top = 14;
              horizontal = 12;
              opacity = .8;
              break;

            default:
              scale = .92;
              top = 28;
              horizontal = 18;
              opacity = .6;
          }

          return Positioned(
            left: horizontal,
            right: horizontal,
            top: top,
            bottom: 0,
            child: Transform.scale(
              scale: scale,
              child: Opacity(
                opacity: opacity,
                child: reverseIndex == 0
                    ? SwipeCard(
                        onSwipeLeft: _removeTopCard,
                        onSwipeRight: _removeTopCard,
                        child: HomeCard(
                          user: user,
                        ),
                      )
                    : IgnorePointer(
                        child: HomeCard(
                          user: user,
                        ),
                      ),
              ),
            ),
          );
        },
      ),
    );
  }
}