import 'package:flutter/material.dart';

class MessageInput extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String>? onSend;
  final VoidCallback? onAdd;
  final VoidCallback? onGallery;
  final VoidCallback? onVoice;

  const MessageInput({
    super.key,
    required this.controller,
    this.onSend,
    this.onAdd,
    this.onGallery,
    this.onVoice,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Container(
        margin: const EdgeInsets.all(16),
        padding: const EdgeInsets.symmetric(
          horizontal: 10,
          vertical: 8,
        ),
        decoration: BoxDecoration(
          color: const Color(0xffF7F5F4),
          borderRadius: BorderRadius.circular(35),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(.05),
              blurRadius: 18,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Row(
          children: [
            /// +
            _iconButton(
              icon: Icons.add,
              onTap: onAdd,
            ),

            const SizedBox(width: 8),

            /// Gallery
            _iconButton(
              icon: Icons.photo_outlined,
              onTap: onGallery,
            ),

            const SizedBox(width: 10),

            /// Message Field
            Expanded(
              child: Container(
                height: 46,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: controller,
                        decoration: const InputDecoration(
                          hintText: "Message Aanya...",
                          hintStyle: TextStyle(
                            color: Color(0xff9A9A9A),
                            fontSize: 14,
                          ),
                          border: InputBorder.none,
                        ),
                      ),
                    ),

                    GestureDetector(
                      onTap: onVoice,
                      child: const Icon(
                        Icons.mic_none_rounded,
                        color: Colors.grey,
                        size: 20,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(width: 10),

            /// Send
            GestureDetector(
              onTap: () {
                final text = controller.text.trim();

                if (text.isEmpty) return;

                onSend?.call(text);
                controller.clear();
              },
              child: Container(
                width: 52,
                height: 52,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [
                      Color(0xffFF7BA3),
                      Color(0xffFF4F87),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: const Icon(
                  Icons.send_rounded,
                  color: Colors.white,
                  size: 22,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _iconButton({
    required IconData icon,
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(25),
      child: Container(
        width: 38,
        height: 38,
        decoration: const BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
        ),
        child: Icon(
          icon,
          size: 20,
          color: Color(0xff6B6B6B),
        ),
      ),
    );
  }
}