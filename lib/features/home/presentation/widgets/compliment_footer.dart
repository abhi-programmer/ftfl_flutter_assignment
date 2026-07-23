import 'package:flutter/material.dart';

class ComplimentFooter extends StatelessWidget {
  final bool enable;
  final bool isRoseSelected;
  final VoidCallback? onRoseTap;
  final VoidCallback? onGiftTap;
  final VoidCallback? onLikeTap;
  final VoidCallback? onSend;
  final int currentLength;
  final int maxLength;

  const ComplimentFooter({
    super.key,
    required this.enable,
    this.isRoseSelected = false,
    this.currentLength = 0,
    this.maxLength = 140,
    this.onRoseTap,
    this.onGiftTap,
    this.onLikeTap,
    this.onSend,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 18),

        /// Bottom Buttons
        Row(
          children: [
            /// Like
            InkWell(
              onTap: onLikeTap,
              borderRadius: BorderRadius.circular(30),
              child: Container(
                width: 52,
                height: 52,
                decoration: const BoxDecoration(
                  color: Color(0xffF5F5F5),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.favorite_border, color: Colors.black87),
              ),
            ),

            const SizedBox(width: 14),

            /// Send
            Expanded(
              child: SizedBox(
                height: 52,
                child: ElevatedButton(
                  onPressed: enable ? onSend : null,
                  style: ElevatedButton.styleFrom(
                    elevation: 0,
                    backgroundColor: const Color(0xffFF4F87),
                    disabledBackgroundColor: const Color(0xffE6E6E6),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(28),
                    ),
                  ),
                  child: Text(
                    "Send Compliment",
                    style: TextStyle(
                      color: enable ? Colors.white : Colors.grey.shade600,
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
