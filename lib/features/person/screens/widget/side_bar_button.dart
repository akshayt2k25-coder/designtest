import 'package:design/common/custom_shapes/rounded_container.dart';
import 'package:design/utils/contstants/colors.dart';
import 'package:design/utils/contstants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'dart:math' as math;

class SidebarButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback onTap;

  const SidebarButton({
    Key? key,
    required this.label,
    required this.icon,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
        // width: 180,
        // height: 60,
        child: Transform.rotate(
      angle: -math.pi / 2,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: UColors.primary, // button color
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(USizes.borderRadiusLg),
              topRight: Radius.circular(USizes.borderRadiusLg),
            ),
          ),
          child: Row(
            children: [
              URoundedContainer(
                backgroundColor: Colors.transparent,
                showBorder: true,
                child: Icon(
                  icon,
                  color: Colors.white,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                label,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    ));
  }
}
