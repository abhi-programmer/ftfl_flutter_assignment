import 'package:flutter/material.dart';
import 'package:ftfl_practical_demo/features/home/presentation/widgets/gallery_image.dart';
import 'package:ftfl_practical_demo/features/home/presentation/widgets/section_title.dart';


class PhotoGalleryCard extends StatelessWidget {
  const PhotoGalleryCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        const SectionTitle(
          title: "Photo Gallery",
        ),

        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 18),
          child: Column(
            children: [

              GalleryImage(
                image: "assets/images/profile4.jpg",
              ),

              GalleryImage(
                image: "assets/images/profile5.jpg",
              ),

              GalleryImage(
                image: "assets/images/profile6.jpg",
              ),

            ],
          ),
        ),
      ],
    );
  }
}