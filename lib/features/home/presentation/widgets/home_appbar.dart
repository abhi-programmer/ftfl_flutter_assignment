import 'package:flutter/material.dart';
import 'package:ftfl_practical_demo/features/notification/presentation/pages/notification_page.dart';

class HomeAppBar extends StatelessWidget {
  const HomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [

        _circle(context, Icons.menu),

        const SizedBox(width: 12),

        Expanded(
          child: Container(
            height: 42,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(30),
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                CircleAvatar(
                  radius: 4,
                  backgroundColor: Colors.red,
                ),

                SizedBox(width: 6),

                Text(
                  "Daily 25",
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(width: 12),

        _circle(context, Icons.bolt_outlined),

        const SizedBox(width: 10),

        _circle(context, Icons.tune),

        const SizedBox(width: 10),

        Stack(
          children: [

            _circle(context,Icons.notifications_none),

            Positioned(
              right: 10,
              top: 10,
              child: Container(
                height: 8,
                width: 8,
                decoration: const BoxDecoration(
                  color: Colors.red,
                  shape: BoxShape.circle,
                ),
              ),
            )
          ],
        )
      ],
    );
  }

  Widget _circle(BuildContext context, IconData icon) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => NotificationPage()));
      },
      child: Container(
        width: 42,
        height: 42,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Icon(
          icon,
          size: 20,
        ),
      ),
    );
  }
}