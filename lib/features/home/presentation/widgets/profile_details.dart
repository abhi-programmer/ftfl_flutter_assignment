import 'package:flutter/material.dart';
import 'package:ftfl_practical_demo/features/home/domain/entities/user_entity.dart';

import 'match_chip.dart';

class ProfileDetails extends StatelessWidget {
  final UserEntity user;
  const ProfileDetails({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      // mainAxisSize: MainAxisSize.min,
      children: [
        /// Match Chips
        Row(
          children: [
            Expanded(
              child: MatchChip(
                textColor: Colors.white,
               boxColor:  Colors.white.withOpacity(.15),
                title: "74% Match", dotColor: Colors.blue),
            ),

            const SizedBox(width: 6),

            Expanded(
              child: MatchChip(
                textColor: Colors.white,
                boxColor: Colors.white.withOpacity(.15),
                title: "98% Trust", dotColor: Colors.green),
            ),

            const SizedBox(width: 6),

            Expanded(
              child: MatchChip(
                textColor: Colors.white,
                boxColor: Colors.white.withOpacity(.15),
                title: "~5m Reply", dotColor: Colors.amber),
            ),
          ],
        ),

        SizedBox(height: 14),

        /// Name
        Row(
          children: [
            Container(
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(
                      color: Colors.green,
                      shape: BoxShape.circle,
                    ),
                  ),
                  SizedBox(width: 12),
            Flexible(
              child: Text(
                user.firstName,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 34,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(width: 6),

            Text(
              user.age.toString(),
              style: TextStyle(color: Colors.white70, fontSize: 28),
            ),

            
          ],
        ),

        const SizedBox(height: 10),

        _item(Icons.location_on, "${user.city} • 7 km away"),

        const SizedBox(height: 6),

        _item(Icons.work_outline, "Fashion Designer • 5'4"),

        const SizedBox(height: 6),

        _item(Icons.favorite_outline, "Serious relationship"),
      ],
    );
  }

  Widget _item(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, color: Colors.white70, size: 16),

        const SizedBox(width: 6),

        Text(text, style: const TextStyle(color: Colors.white, fontSize: 14)),
      ],
    );
  }
}
