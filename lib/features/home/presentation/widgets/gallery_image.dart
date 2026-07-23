import 'package:flutter/material.dart';

class GalleryImage extends StatelessWidget {
  final String image;
  final double height;

  const GalleryImage({
    super.key,
    required this.image,
    this.height = 420,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        image: DecorationImage(
          image: AssetImage(image),
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}