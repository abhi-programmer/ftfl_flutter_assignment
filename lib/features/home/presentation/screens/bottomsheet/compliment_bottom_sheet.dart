import 'package:flutter/material.dart';
import 'package:ftfl_practical_demo/features/compliment_ideas/presentation/pages/compliment_ideas_page.dart';
import 'package:ftfl_practical_demo/features/home/data/models/compliment_sheet_type.dart';
import 'package:ftfl_practical_demo/features/home/presentation/widgets/compliment_action_buttons.dart';
import 'package:ftfl_practical_demo/features/home/presentation/widgets/compliment_footer.dart';
import 'package:ftfl_practical_demo/features/home/presentation/widgets/compliment_header.dart';
import 'package:ftfl_practical_demo/features/home/presentation/widgets/compliment_text_field.dart';

Future<void> showComplimentBottomSheet({
  required BuildContext context,
  required ComplimentSheetType type,
}) {
  return showModalBottomSheet(
    context: context,
    isDismissible: true,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) {
      return ComplimentBottomSheet(type: type);
    },
  );
}

class ComplimentBottomSheet extends StatefulWidget {
  final ComplimentSheetType type;

  const ComplimentBottomSheet({super.key, required this.type});

  @override
  State<ComplimentBottomSheet> createState() => _ComplimentBottomSheetState();
}

class _ComplimentBottomSheetState extends State<ComplimentBottomSheet> {
  final TextEditingController controller = TextEditingController();

  bool isEnable = false;

  @override
  void initState() {
    super.initState();

    controller.addListener(() {
      setState(() {
        isEnable = controller.text.trim().isNotEmpty;
      });
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  String get title {
    switch (widget.type) {
      case ComplimentSheetType.prompt:
        return "Prompt";

      case ComplimentSheetType.about:
        return "About";

      case ComplimentSheetType.bio:
        return "Bio";
    }
  }

  String get hint {
    switch (widget.type) {
      case ComplimentSheetType.prompt:
        return "Write a sweet compliment...";

      case ComplimentSheetType.about:
        return "Write something about yourself...";

      case ComplimentSheetType.bio:
        return "Tell everyone about yourself...";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        left: 18,
        right: 18,
        top: 14,
        bottom: MediaQuery.of(context).viewInsets.bottom + 18,
      ),
      decoration: const BoxDecoration(
        color: Color(0xffFBF8F5),
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 8),

            Container(
              width: 45,
              height: 5,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(20),
              ),
            ),

            const SizedBox(height: 18),

            ComplimentHeader(title: title),

            const SizedBox(height: 16),

            ComplimentTextField(controller: controller, hint: hint),

            const SizedBox(height: 14),

            const ComplimentActionButtons(),

            const SizedBox(height: 16),

            ComplimentFooter(
              enable: isEnable,
              onSend: () {
                if (widget.type == ComplimentSheetType.about ||
                    widget.type == ComplimentSheetType.bio) {
                  Navigator.pop(context);
                } else {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ComplimentIdeasPage(),
                    ),
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
