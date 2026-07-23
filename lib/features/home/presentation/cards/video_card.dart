import 'package:flutter/material.dart';
import 'package:ftfl_practical_demo/features/home/presentation/widgets/common_profile_card.dart';


class VideoCard extends StatelessWidget {
  final String thumbnail;
  final String title;
  final String duration;

  const VideoCard({
    super.key,
    required this.thumbnail,
    required this.title,
    required this.duration,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 24),
      child: Stack(
        clipBehavior: Clip.none,
        children: [

          CommonProfileCard(
            padding: const EdgeInsets.all(10),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: AspectRatio(
                aspectRatio: .78,
                child: Stack(
                  fit: StackFit.expand,
                  children: [

                    /// Thumbnail
                    Image.asset(
                      thumbnail,
                      fit: BoxFit.cover,
                    ),

                    /// Gradient
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [

                            Colors.transparent,

                            Colors.transparent,

                            Colors.black.withOpacity(.75),

                          ],
                        ),
                      ),
                    ),

                    /// Play Button
                    Center(
                      child: Container(
                        width: 72,
                        height: 72,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(.95),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.play_arrow_rounded,
                          size: 44,
                          color: Colors.black,
                        ),
                      ),
                    ),

                    /// Bottom Text
                    Positioned(
                      left: 18,
                      right: 18,
                      bottom: 18,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          Text(
                            title,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 4),

                          Row(
                            children: [

                              const Icon(
                                Icons.play_circle_outline,
                                color: Colors.white70,
                                size: 16,
                              ),

                              const SizedBox(width: 6),

                              Text(
                                duration,
                                style: const TextStyle(
                                  color: Colors.white70,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          )
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          /// Rose Button
          Positioned(
            right: 28,
            bottom: -12,
            child: Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(.12),
                    blurRadius: 12,
                  ),
                ],
              ),
              child: const Center(
                child: Text(
                  "🌹",
                  style: TextStyle(fontSize: 22),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}