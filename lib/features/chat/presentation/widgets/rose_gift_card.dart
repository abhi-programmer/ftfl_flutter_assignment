import 'package:flutter/material.dart';

class RoseGiftCard extends StatelessWidget {
  const RoseGiftCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          /// Rose Image
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: const Color(0xffFFF3F6),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Center(
              child: Text(
                "🌹",
                style: TextStyle(fontSize: 24),
              ),
            ),
          ),

          const SizedBox(width: 12),

          /// Text
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Text(
                      "Rose",
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),

                    const Spacer(),

                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xffFFE8EE),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        "SENT",
                        style: TextStyle(
                          fontSize: 10,
                          color: Color(0xffFF4F87),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 3),

                const Row(
                  children: [
                    Icon(
                      Icons.monetization_on,
                      color: Color(0xffF5A623),
                      size: 15,
                    ),
                    SizedBox(width: 4),
                    Text(
                      "10 coins",
                      style: TextStyle(
                        color: Color(0xffF5A623),
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 8),

                RichText(
                  text: TextSpan(
                    style: TextStyle(
                      color: Colors.grey.shade600,
                      fontSize: 12,
                      fontStyle: FontStyle.italic,
                    ),
                    children: const [
                      TextSpan(
                        text: "A little something to brighten your day ",
                      ),
                      TextSpan(text: "🌹"),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}