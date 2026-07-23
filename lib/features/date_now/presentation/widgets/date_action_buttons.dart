import 'package:flutter/material.dart';

class DateActionButtons extends StatelessWidget {
  const DateActionButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        /// Skip
        // Expanded(
        //   child: OutlinedButton(
        //     onPressed: () {},

        //     style: OutlinedButton.styleFrom(
        //       minimumSize: const Size(double.infinity, 56),
        //       side: BorderSide(
        //         color: Colors.grey.shade300,
        //         width: 1.2,
        //       ),
        //       shape: RoundedRectangleBorder(
        //         borderRadius: BorderRadius.circular(18),
        //       ),
        //       backgroundColor: Colors.white,
        //     ),

        //     child: const Text(
        //       "Skip",
        //       style: TextStyle(
        //         fontSize: 17,
        //         color: Colors.black,
        //         fontWeight: FontWeight.w600,
        //       ),
        //     ),
        //   ),
        // ),

Expanded(
          child: ElevatedButton(
            onPressed: () {},

            style: ElevatedButton.styleFrom(
              minimumSize: const Size(double.infinity, 56),
              backgroundColor:  Colors.grey.shade300,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
            ),

            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.close_outlined, color: Color(0xffFF4F87) , size: 18),

                SizedBox(width: 8),

                Text(
                  "Skip",
                  style: TextStyle(
                    color: Color(0xffFF4F87),
                    fontWeight: FontWeight.w700,
                    fontSize: 17,
                  ),
                ),
              ],
            ),
          ),
        ),
     
        const SizedBox(width: 14),

        /// Request Date
        Expanded(
          flex: 2,
          child: ElevatedButton(
            onPressed: () {},

            style: ElevatedButton.styleFrom(
              minimumSize: const Size(double.infinity, 56),
              backgroundColor: const Color(0xffFF4F87),
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
            ),

            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.calendar_month_outlined, color: Colors.white, size: 18),

                SizedBox(width: 8),

                Text(
                  "Request Date",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 17,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}