import 'package:flutter/material.dart';
import 'package:ftfl_practical_demo/features/chat/presentation/widgets/chat_appbar.dart';
import 'package:ftfl_practical_demo/features/chat/presentation/widgets/date_invitation_card.dart';
import 'package:ftfl_practical_demo/features/chat/presentation/widgets/gift_chips.dart';
import 'package:ftfl_practical_demo/features/chat/presentation/widgets/message_bubble.dart';
import 'package:ftfl_practical_demo/features/chat/presentation/widgets/message_input.dart';
import 'package:ftfl_practical_demo/features/chat/presentation/widgets/relationship_progress.dart';
import 'package:ftfl_practical_demo/features/chat/presentation/widgets/rose_gift_card.dart';
import 'package:ftfl_practical_demo/features/chat/presentation/widgets/today_divider.dart';


class MessageDetailsPage extends StatefulWidget {
  const MessageDetailsPage({super.key});

  @override
  State<MessageDetailsPage> createState() => _MessageDetailsPageState();
}

class _MessageDetailsPageState extends State<MessageDetailsPage> {
  final TextEditingController _controller = TextEditingController();

  final List<_ChatMessage> messages = [
    _ChatMessage(
      text: "Hey! 😊",
      time: "09:20 AM",
      isMe: false,
    ),
    _ChatMessage(
      text: "Hi Aanya!",
      time: "09:21 AM",
      isMe: true,
      seen: true,
    ),
    _ChatMessage(
      text: "Looking forward to meeting you today ❤️",
      time: "09:22 AM",
      isMe: false,
    ),
    _ChatMessage(
      text: "Same here. See you at 7 PM.",
      time: "09:23 AM",
      isMe: true,
      seen: true,
    ),
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _sendMessage(String text) {
    setState(() {
      messages.add(
        _ChatMessage(
          text: text,
          time: "Now",
          isMe: true,
          seen: false,
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF8F7F4),

      body: SafeArea(
        child: Column(
          children: [
            /// AppBar
            const ChatAppBar(),

            /// Progress
            const RelationshipProgress(),

            const SizedBox(height: 10),

            /// Chips
            const GiftChips(),

            const SizedBox(height: 16),

            /// Messages
            Expanded(
              child: ListView(
                padding: const EdgeInsets.only(bottom: 20),
                children: [
                  const DateInvitationCard(),

                  const TodayDivider(),

                  ...messages.map(
                    (e) => MessageBubble(
                      message: e.text,
                      time: e.time,
                      isMe: e.isMe,
                      seen: e.seen,
                    ),
                  ),

                  const RoseGiftCard(),

                  const SizedBox(height: 20),
                ],
              ),
            ),

            /// Bottom Input
            MessageInput(
              controller: _controller,
              onSend: _sendMessage,
             
              onVoice: () {},
            ),
          ],
        ),
      ),
    );
  }
}

class _ChatMessage {
  final String text;
  final String time;
  final bool isMe;
  final bool seen;

  _ChatMessage({
    required this.text,
    required this.time,
    required this.isMe,
    this.seen = false,
  });
}