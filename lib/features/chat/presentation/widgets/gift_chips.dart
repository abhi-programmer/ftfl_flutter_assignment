import 'package:flutter/material.dart';

class GiftChips extends StatefulWidget {
  const GiftChips({super.key});

  @override
  State<GiftChips> createState() => _GiftChipsState();
}

class _GiftChipsState extends State<GiftChips> {
  int selectedIndex = 0;

  final List<_ChipModel> chips = [
    _ChipModel(
      icon: Icons.redeem,
      title: "Gifts",
      count: 12,
    ),
    _ChipModel(
      icon: Icons.favorite_border,
      title: "Compliments",
    ),
    _ChipModel(
      icon: Icons.calendar_today_outlined,
      title: "Date Invites",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 42,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal,
        itemCount: chips.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (context, index) {
          final item = chips[index];

          final selected = selectedIndex == index;

          return InkWell(
            borderRadius: BorderRadius.circular(30),
            onTap: () {
              setState(() {
                selectedIndex = index;
              });
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              padding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 8,
              ),
              decoration: BoxDecoration(
                color: selected
                    ? const Color(0xffFF4F87)
                    : Colors.white,
                borderRadius: BorderRadius.circular(30),
                border: Border.all(
                  color: selected
                      ? const Color(0xffFF4F87)
                      : Colors.grey.shade300,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(.04),
                    blurRadius: 8,
                  )
                ],
              ),
              child: Row(
                children: [
                  Icon(
                    item.icon,
                    size: 16,
                    color: selected
                        ? Colors.white
                        : Colors.grey.shade700,
                  ),

                  const SizedBox(width: 6),

                  Text(
                    item.title,
                    style: TextStyle(
                      color: selected
                          ? Colors.white
                          : Colors.black87,
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                  ),

                  if (item.count != null) ...[
                    const SizedBox(width: 6),

                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: selected
                            ? Colors.white
                            : const Color(0xffFFE5EE),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        item.count.toString(),
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: selected
                              ? const Color(0xffFF4F87)
                              : const Color(0xffFF4F87),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _ChipModel {
  final IconData icon;
  final String title;
  final int? count;

  _ChipModel({
    required this.icon,
    required this.title,
    this.count,
  });
}