import 'package:flutter/material.dart';

class ComplimentHeader extends StatelessWidget {
  final String title;
  final int comments;
  final int roses;
  final int balance;

  const ComplimentHeader({
    super.key,
    required this.title,
    this.comments = 3,
    this.roses = 2,
    this.balance = 5258,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// Top Title
        Text(
          "COMPLIMENTING",
          style: TextStyle(
            fontSize: 11,
            letterSpacing: 1.5,
            color: Colors.grey.shade600,
            fontWeight: FontWeight.w600,
          ),
        ),

        const SizedBox(height: 4),

        Text(
          title,
          style: const TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w700,
            color: Colors.black87,
          ),
        ),

        const SizedBox(height: 14),

        Row(
          children: [
            _InfoChip(
              icon: Icons.mode_comment_outlined,
              text: "$comments comments",
            ),

            const SizedBox(width: 10),

            _InfoChip(
              emoji: "🌹",
              text: "$roses roses",
            ),

            const SizedBox(width: 10),

            _InfoChip(
              icon: Icons.monetization_on_rounded,
              iconColor: const Color(0xffF5B300),
              text: "$balance balance",
            ),
          ],
        ),
      ],
    );
  }
}

class _InfoChip extends StatelessWidget {
  final IconData? icon;
  final Color? iconColor;
  final String? emoji;
  final String text;

  const _InfoChip({
    this.icon,
    this.iconColor,
    this.emoji,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (emoji != null)
          Text(
            emoji!,
            style: const TextStyle(fontSize: 14),
          )
        else
          Icon(
            icon,
            size: 16,
            color: iconColor ?? Colors.grey.shade600,
          ),

        const SizedBox(width: 4),

        Text(
          text,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey.shade700,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}