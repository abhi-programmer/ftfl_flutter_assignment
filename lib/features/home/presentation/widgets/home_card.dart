import 'package:flutter/material.dart';
import 'package:ftfl_practical_demo/features/home/domain/entities/user_entity.dart';

import 'profile_details.dart';

class HomeCard extends StatelessWidget {
  final UserEntity user;

  const HomeCard({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      elevation: 10,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
      child: Stack(
        fit: StackFit.expand,
        children: [
          /// Image
          Image.network(
            user.image,
            fit: BoxFit.cover,
            loadingBuilder: (context, child, progress) {
              if (progress == null) return child;

              return const Center(child: CircularProgressIndicator());
            },
            errorBuilder: (_, __, ___) {
              return Container(
                color: Colors.grey.shade300,
                child: const Icon(Icons.person, size: 80),
              );
            },
          ),

          /// Gradient
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  Colors.transparent,
                  Colors.black.withOpacity(.2),
                  Colors.black.withOpacity(.55),
                  Colors.black.withOpacity(.92),
                ],
              ),
            ),
          ),

          /// Left Button
          Positioned(
            left: 18,
            top: 18,
            child: _circleButton(Icons.refresh_outlined),
          ),

          /// Right Button
          Positioned(
            right: 18,
            top: 18,
            child: _circleButton(Icons.more_vert),
          ),

          /// Bottom Details
          Positioned(
            left: 18,
            right: 18,
            bottom: 20,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(child: ProfileDetails(user: user)),

                const SizedBox(width: 12),

                _roseButton(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _circleButton(IconData icon) {
    return Container(
      width: 44,
      height: 44,
      decoration: const BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: Colors.black87),
    );
  }

  Widget _roseButton() {
    return Container(
      width: 64,
      height: 64,
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(.15), blurRadius: 15),
        ],
      ),
      child: const Center(child: Text("🌹", style: TextStyle(fontSize: 28))),
    );
  }
}
