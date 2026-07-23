import 'package:flutter/material.dart';
import 'package:ftfl_practical_demo/features/chat/domain/entities/chat_entity.dart';


class MessageCard extends StatelessWidget {
  final ChatEntity item;

  const MessageCard({
    super.key,
    required this.item,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.05),
            blurRadius: 15,
            offset: const Offset(0, 5),
          )
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Avatar
          Stack(
            children: [
              CircleAvatar(
                radius: 28,
                backgroundImage: NetworkImage(item.image),
              ),

              if (item.online)
                Positioned(
                  right: 1,
                  bottom: 2,
                  child: Container(
                    width: 14,
                    height: 14,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: Container(
                      margin: const EdgeInsets.all(2),
                      decoration: const BoxDecoration(
                        color: Colors.green,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ),
            ],
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// Name + Match + Time
                Row(
                  children: [
                    Text(
                      "${item.name}, ${item.age}",
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                      ),
                    ),

                    const SizedBox(width: 6),

                    Text(
                      "${item.match}% Match",
                      style: const TextStyle(
                        color: Color(0xffFF4F87),
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    const Spacer(),

                    Text(
                      item.time,
                      style: TextStyle(
                        color: Colors.grey.shade500,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 4),

                /// Message
                Text(
                  item.message,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: item.typing
                        ? Colors.pink
                        : Colors.grey.shade700,
                    fontWeight: item.typing
                        ? FontWeight.w600
                        : FontWeight.normal,
                  ),
                ),

                const SizedBox(height: 10),

                /// Progress
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    value: item.progress,
                    minHeight: 5,
                    backgroundColor: Colors.grey.shade200,
                    valueColor:
                        const AlwaysStoppedAnimation(Color(0xffFF4F87)),
                  ),
                ),

                const SizedBox(height: 8),

                Row(
                  children: [
                    Text(
                      "${(item.progress * 20).toInt()}/25",
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontSize: 11,
                      ),
                    ),

                    const SizedBox(width: 4),

                    Text(
                      item.typing
                          ? "for Premium Rose 🌹"
                          : "Gift unlocked! 🎁",
                      style: TextStyle(
                        color: item.typing
                            ? Colors.grey.shade600
                            : Colors.green,
                        fontWeight: FontWeight.w600,
                        fontSize: 11,
                      ),
                    ),

                    const Spacer(),

                    if (item.unread)
                      Container(
                        height: 22,
                        width: 22,
                        alignment: Alignment.center,
                        decoration: const BoxDecoration(
                          color: Color(0xffFF4F87),
                          shape: BoxShape.circle,
                        ),
                        child: Text(
                          item.unreadCount.toString(),
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 11,
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}