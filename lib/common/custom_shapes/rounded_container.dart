import 'package:design/utils/contstants/colors.dart';
import 'package:design/utils/contstants/sizes.dart';
import 'package:flutter/material.dart';

class URoundedContainer extends StatelessWidget {
  const URoundedContainer(
      {super.key,
      this.width = 34,
      this.height = 34,
      this.radius = USizes.cardRadiusLg,
      this.child,
      this.showBorder = false,
      this.borderColor = UColors.borderPrimary,
      this.backgroundColor,
      this.padding,
      this.margin});

  final double width, height;
  final double radius;
  final Widget? child;
  final bool showBorder;
  final Color? borderColor, backgroundColor;
  final EdgeInsetsGeometry? padding, margin;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width, // default 0
      height: height, // default 0
      padding: padding, // default 0
      margin: margin, // default 0
      decoration: BoxDecoration(
          color: backgroundColor ?? Color(0xffF1F4F5), // default white
          borderRadius: BorderRadius.circular(
              radius), // default 16, which is card radius large
          border: showBorder /*false*/
              ? Border.all(color: borderColor!)
              : null // white color default
          ),
      child: child,
    );
  }
}
