import 'package:design/common/custom_shapes/rounded_container.dart';
import 'package:design/common/widgets/curved_image_container.dart';
import 'package:design/common/widgets/status_circular_widget.dart';
import 'package:design/utils/contstants/assets/app_images.dart';
import 'package:design/utils/contstants/colors.dart';
import 'package:design/utils/contstants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';

class SocialPostCard extends StatelessWidget {
  final String userName;
  final String postText;
  final List<String>? imageUrls;
  final int likes;
  final int comments;
  final int shares;
  final String? previewComment;
  final String reaction;

  const SocialPostCard({
    Key? key,
    required this.userName,
    required this.postText,
    this.imageUrls,
    required this.likes,
    required this.comments,
    required this.shares,
    this.previewComment,
    this.reaction = "love",
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      // margin: const EdgeInsets.all(12),
      color: UColors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: StatusCircleAvatar(
                imageUrl: UImages.homeSearch, ringWidth: 0, radius: 20,

                // online
              ),
              title: Text(
                userName,
                style: Theme.of(context).textTheme.titleMedium!.copyWith(
                    fontWeight: FontWeight.w600, color: UColors.primary),
              ),
              subtitle: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.public,
                    size: 10,
                    color: Color(0xff99A1BE),
                  ),
                  SizedBox(
                    width: 2,
                  ),
                  Text(
                    "2 Hours ago",
                    style: Theme.of(context).textTheme.labelMedium!.copyWith(
                        fontWeight: FontWeight.w400,
                        color: Color(0xff99A1BE),
                        fontSize: 10.sp),
                  ),
                ],
              ),
              trailing: URoundedContainer(
                child: Icon(
                  Icons.more_horiz,
                  color: Color(0xff99A1BE),
                ),
              ),
            ), // User name

            const SizedBox(height: 2),

            // Post text
            Text(
              postText,
              style: Theme.of(context).textTheme.titleMedium!.copyWith(
                  color: UColors.primary, fontWeight: FontWeight.w400),
            ),
            const SizedBox(height: 12),

            // Images
            if (imageUrls != null)
              SizedBox(
                height: 210.h,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: imageUrls!.length,
                  itemBuilder: (context, index) {
                    return CurvedImageContainer(
                      width: 100,
                      imageUrl: imageUrls![index],
                      isGallery: index == imageUrls!.length - 1,
                      onPressed: () {},
                    );
                  },
                ),
              ),
            const SizedBox(height: 12),

            // Likes, comments, shares
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  "$likes likes",
                  style: Theme.of(context)
                      .textTheme
                      .bodySmall!
                      .copyWith(fontSize: 10),
                ),
                SizedBox(
                  width: USizes.sm,
                ),
                Text(
                  "$comments comments",
                  style: Theme.of(context)
                      .textTheme
                      .bodySmall!
                      .copyWith(fontSize: 10),
                ),
                SizedBox(
                  width: USizes.sm,
                ),
                Text(
                  "$shares shares",
                  style: Theme.of(context)
                      .textTheme
                      .bodySmall!
                      .copyWith(fontSize: 10),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                URoundedContainer(
                  child: Icon(
                    Icons.thumb_up,
                    size: 15,
                    color: UColors.buttonPrimary,
                  ),
                ),
                SizedBox(
                  width: USizes.sm,
                ),
                URoundedContainer(
                  child: Icon(
                    Icons.message,
                    size: 15,
                    color: UColors.buttonPrimary,
                  ),
                ),
                SizedBox(
                  width: USizes.sm,
                ),
                URoundedContainer(
                  child: Icon(
                    Iconsax.forward,
                    size: 15,
                    color: UColors.buttonPrimary,
                  ),
                ),
                Spacer(),
                Text(
                  "You Reacted",
                  style: Theme.of(context)
                      .textTheme
                      .bodySmall!
                      .copyWith(fontSize: 10),
                ),
                SizedBox(
                  width: USizes.sm,
                ),
                reaction == "love"
                    ? const Icon(
                        Icons.favorite,
                        color: Colors.red,
                      )
                    : const Icon(
                        Icons.star,
                        color: Color(0xFFFFD700), // Gold
                      )
              ],
            ),

            // Preview comment
            if (previewComment != null) ...[
              Divider(
                thickness: .5,
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: StatusCircleAvatar(
                  imageUrl: UImages.homeSearch, ringWidth: 0, radius: 20,

                  // online
                ),
                title: Text(
                  userName,
                  style: Theme.of(context).textTheme.titleMedium!.copyWith(
                      fontWeight: FontWeight.w600, color: UColors.primary),
                ),
                subtitle: SizedBox(
                  width: 300.w,
                  child: Text(
                    previewComment!,
                    style: Theme.of(context).textTheme.bodySmall!.copyWith(
                          fontStyle: FontStyle.normal,
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color: Colors.grey[700],
                        ),
                  ),
                ),
                trailing: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: const [
                    Icon(
                      Icons.more_vert,
                      color: Color(0xff99A1BE),
                    ),
                  ],
                ),
              ),
              Row(
                children: [
                  SizedBox(
                    width: USizes.lg + 30,
                  ),
                  Text(
                    "Like",
                    style: Theme.of(context).textTheme.bodySmall!.copyWith(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        color: UColors.primary),
                  ),
                  SizedBox(
                    width: USizes.sm,
                  ),
                  Text(
                    "Reply",
                    style: Theme.of(context).textTheme.bodySmall!.copyWith(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        color: UColors.primary),
                  ),
                  SizedBox(
                    width: USizes.sm,
                  ),
                  Text(
                    "2m",
                    style: Theme.of(context).textTheme.bodySmall!.copyWith(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        color: UColors.primary),
                  ),
                ],
              )
            ]
          ],
        ),
      ),
    );
  }
}
