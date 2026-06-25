import 'package:design/common/widgets/app_button.dart';
import 'package:design/utils/contstants/assets/app_vector.dart';
import 'package:design/utils/contstants/colors.dart';
import 'package:design/utils/contstants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class GroupCard extends StatelessWidget {
  final String imageUrl;
  final String title;
  final String members;
  final String postsPerDay;
  final VoidCallback onJoin;

  const GroupCard({
    Key? key,
    required this.imageUrl,
    required this.title,
    required this.members,
    required this.postsPerDay,
    required this.onJoin,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      color: UColors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(7.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Background image
            ClipRRect(
              borderRadius: const BorderRadius.all(Radius.circular(16)),
              child: Image.network(
                imageUrl,
                fit: BoxFit.cover,
                height: 150,
                width: double.infinity,
              ),
            ),
            SizedBox(
              height: 8.h,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: SvgPicture.asset(APpVectors.member),
                ),
                SizedBox(
                  width: 3,
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: Theme.of(context).textTheme.titleMedium!.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                    // const SizedBox(height: 4),
                    Text(
                      "$members members • $postsPerDay \n posts a day",
                      style: Theme.of(context)
                          .textTheme
                          .bodySmall!
                          .copyWith(fontSize: 10, fontWeight: FontWeight.w400),
                    ),
                  ],
                ),
                Spacer(),
                AppButton(
                  text: "Join group",
                  height: 14,
                  textStyle: TextStyle(
                    fontSize: 12,
                    color: UColors.white,
                    fontWeight: FontWeight.w700,
                  ),
                  borderRadius: BorderRadius.circular(20.r),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
