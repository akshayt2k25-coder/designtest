import 'package:design/common/custom_shapes/rounded_container.dart';
import 'package:design/common/widgets/status_circular_widget.dart';
import 'package:design/utils/contstants/assets/app_images.dart';
import 'package:design/utils/contstants/colors.dart';
import 'package:flutter/material.dart';

class CurvedImageContainer extends StatelessWidget {
  final String imageUrl;
  final String? buttonText;
  final VoidCallback onPressed;
  final double height;
  final double width;
  final bool isStatus;
  final bool isGallery;
  const CurvedImageContainer(
      {super.key,
      required this.imageUrl,
      this.buttonText,
      this.width = 150,
      this.isGallery = false,
      this.isStatus = true,
      required this.onPressed,
      this.height = 200});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      child: Column(
        children: [
          Stack(
            children: [
              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 4,
                child:
                    // Background image
                    ClipRRect(
                  borderRadius: const BorderRadius.all(Radius.circular(16)),
                  child: Image.network(
                    imageUrl,
                    fit: BoxFit.cover,
                    height: height,
                    width: width,
                  ),
                ),
                // Button
              ),
              if (isGallery)
                Positioned(
                  bottom: 40,
                  right: 0,
                  child: URoundedContainer(
                    radius: 30,
                    height: 40,
                    width: 40,
                    backgroundColor: UColors.buttonPrimary,
                    child: Icon(
                      Icons.photo_album,
                      color: UColors.white,
                    ),
                  ),
                ),
              if (buttonText != null)
                Positioned(
                  bottom: -2,
                  right: 65,
                  child: StatusCircleAvatar(
                    imageUrl: UImages.homeSearch, ringWidth: 2,

                    // online
                  ),
                )
            ],
          ),
          if (buttonText != null)
            Text(
              buttonText!,
              style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                    color: Colors.black,
                  ),
            )
        ],
      ),
    );
  }
}
