import 'package:design/utils/contstants/colors.dart';
import 'package:design/utils/contstants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class IconCard extends StatelessWidget {
  final String text;
  final String image;
  const IconCard({
    super.key,
    required this.text,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(USizes.buttonRadius),
          color: UColors.white),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 12, horizontal: 6),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SvgPicture.asset(image),
            SizedBox(
              height: 8,
            ),
            Text(
              text,
              style: Theme.of(context).textTheme.bodySmall!.copyWith(
                  color: Color(0xff19295C),
                  fontWeight: FontWeight.bold,
                  fontSize: 13),
            )
          ],
        ),
      ),
    );
  }
}
