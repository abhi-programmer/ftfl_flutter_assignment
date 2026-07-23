import 'package:flutter/material.dart';

class RelationshipProgress extends StatelessWidget {
  final double progress;
  final int level;

  const RelationshipProgress({
    super.key,
    this.progress = .78,
    this.level = 5,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: const Color(0xffF8F7F4),
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Top Row
          Row(
            children: [
              Text(
                "RELATIONSHIP PROGRESS",
                style: TextStyle(
                  fontSize: 11,
                  color: Colors.grey.shade600,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1,
                ),
              ),

              const Spacer(),

              Text(
                "LEVEL $level",
                style: TextStyle(
                  fontSize: 11,
                  color: Colors.grey.shade600,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          /// Progress Bar
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 6,
              backgroundColor: const Color(0xffF1D9DF),
              valueColor: const AlwaysStoppedAnimation(
                Color(0xffFF4F87),
              ),
            ),
          ),

          const SizedBox(height: 10),

          /// Milestone Row
          Row(
            children: [
              const Icon(
                Icons.workspace_premium_rounded,
                color: Color(0xffF4B400),
                size: 16,
              ),

              const SizedBox(width: 6),

              Text(
                "Milestone reached!",
                style: TextStyle(
                  color: Colors.grey.shade700,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),

              const SizedBox(width: 5),

              const Expanded(
                child: Text(
                  "Premium Badge unlocked",
                  style: TextStyle(
                    color: Color(0xffFF4F87),
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}