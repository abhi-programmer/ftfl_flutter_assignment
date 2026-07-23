import 'package:flutter/material.dart';

class MessageBubble extends StatelessWidget {
  final String message;
  final String time;
  final bool isMe;
  final bool seen;

  const MessageBubble({
    super.key,
    required this.message,
    required this.time,
    this.isMe = false,
    this.seen = false,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment:
          isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * .75,
        ),
        margin: EdgeInsets.only(
          left: isMe ? 60 : 16,
          right: isMe ? 16 : 60,
          bottom: 12,
        ),
        padding: const EdgeInsets.fromLTRB(14, 12, 14, 10),
        decoration: BoxDecoration(
          color: isMe
              ? const Color(0xffFF4F87)
              : Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(20),
            topRight: const Radius.circular(20),
            bottomLeft:
                Radius.circular(isMe ? 20 : 4),
            bottomRight:
                Radius.circular(isMe ? 4 : 20),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(.05),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                message,
                style: TextStyle(
                  color:
                      isMe ? Colors.white : Colors.black87,
                  fontSize: 15,
                  height: 1.45,
                ),
              ),
            ),

            const SizedBox(height: 6),

            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  time,
                  style: TextStyle(
                    fontSize: 11,
                    color: isMe
                        ? Colors.white70
                        : Colors.grey,
                  ),
                ),

                if (isMe) ...[
                  const SizedBox(width: 5),

                  Icon(
                    seen
                        ? Icons.done_all
                        : Icons.done,
                    size: 15,
                    color: seen
                        ? Colors.lightBlueAccent
                        : Colors.white70,
                  ),
                ]
              ],
            )
          ],
        ),
      ),
    );
  }
}