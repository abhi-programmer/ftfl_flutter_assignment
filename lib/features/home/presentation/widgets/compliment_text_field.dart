import 'package:flutter/material.dart';

class ComplimentTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final int maxLength;
  final VoidCallback? onTry;

  const ComplimentTextField({
    super.key,
    required this.controller,
    required this.hint,
    this.maxLength = 140,
    this.onTry,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 125,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: const Color(0xffE9E4DF),
        ),
      ),
      child: Stack(
        children: [
          /// TextField
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 45),
            child: TextField(
              controller: controller,
              maxLength: maxLength,
              maxLines: null,
              expands: true,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(
                hintText: hint,
                border: InputBorder.none,
                counterText: "",
                hintStyle: TextStyle(
                  color: Colors.grey.shade500,
                  fontSize: 14,
                ),
              ),
            ),
          ),

          /// Try AI Button
          Positioned(
            right: 12,
            bottom: 10,
            child: InkWell(
              onTap: onTry,
              borderRadius: BorderRadius.circular(18),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xffFFF6F8),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: const Color(0xffFFD7E5),
                  ),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "💡",
                      style: TextStyle(fontSize: 13),
                    ),
                    SizedBox(width: 5),
                    Text(
                      "Try",
                      style: TextStyle(
                        color: Color(0xffFF4F87),
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}