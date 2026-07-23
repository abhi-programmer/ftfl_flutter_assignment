import 'package:flutter/material.dart';

class ComplimentActionButtons extends StatelessWidget {
  final bool roseSelected;
  final int currentLength;
  final int maxLength;
  final VoidCallback? onRoseTap;
  final VoidCallback? onGiftTap;

  const ComplimentActionButtons({
    super.key,
    this.roseSelected = true,
    this.currentLength = 0,
    this.maxLength = 140,
    this.onRoseTap,
    this.onGiftTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        /// Rose Button
        GestureDetector(
          onTap: onRoseTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 9,
            ),
            decoration: BoxDecoration(
              color: roseSelected
                  ? const Color(0xffFFF2F6)
                  : Colors.white,
              borderRadius: BorderRadius.circular(25),
              border: Border.all(
                color: roseSelected
                    ? const Color(0xffFF4F87)
                    : const Color(0xffE4E4E4),
              ),
            ),
            child: const Row(
              children: [
                Text(
                  "🌹",
                  style: TextStyle(fontSize: 16),
                ),
                SizedBox(width: 6),
                Text(
                  "Rose",
                  style: TextStyle(
                    color: Color(0xffFF4F87),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(width: 10),

        /// Gift Button
        GestureDetector(
          onTap: onGiftTap,
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 9,
            ),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(25),
              border: Border.all(
                color: const Color(0xffE4E4E4),
              ),
            ),
            child: const Row(
              children: [
                Icon(
                  Icons.card_giftcard_rounded,
                  size: 18,
                  color: Colors.black87,
                ),
                SizedBox(width: 6),
                Text(
                  "Select Gift",
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          ),
        ),

        const Spacer(),

        /// Counter
        Text(
          "$currentLength/$maxLength",
          style: TextStyle(
            fontSize: 13,
            color: Colors.grey.shade600,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}