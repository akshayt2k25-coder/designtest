import 'package:design/utils/contstants/colors.dart';
import 'package:design/utils/contstants/sizes.dart';
import 'package:flutter/material.dart';

class AboutSection extends StatelessWidget {
  final String title, subTitle;
  const AboutSection({
    super.key,
    required this.title,
    required this.subTitle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: UColors.buttonPrimary),
        ),
        SizedBox(
          height: USizes.sm,
        ),
        Text(
          subTitle,
          style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: Color(0xff1A1C1E)),
        )
      ],
    );
  }
}
