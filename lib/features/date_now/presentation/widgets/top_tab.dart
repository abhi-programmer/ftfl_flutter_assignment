import 'package:flutter/material.dart';

class TopTab extends StatelessWidget {

  final String title;

  final bool selected;

  const TopTab({

    super.key,

    required this.title,

    this.selected=false,

  });

  @override
  Widget build(BuildContext context) {

    return Container(

      alignment: Alignment.center,

      padding: const EdgeInsets.symmetric(horizontal: 26),

      decoration: BoxDecoration(

        color: selected
            ? const Color(0xffFFE6EE)
            : Colors.white,

        border: Border.all(

          color: selected
              ? const Color(0xffFF4F87)
              : Colors.grey.shade300,

        ),

        borderRadius: BorderRadius.circular(25),

      ),

      child: Text(

        title,

        style: TextStyle(

          color: selected
              ? const Color(0xffFF4F87)
              : Colors.black,

          fontWeight: FontWeight.w600,

        ),

      ),

    );

  }

}