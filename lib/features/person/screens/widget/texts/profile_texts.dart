import 'package:design/utils/contstants/colors.dart';
import 'package:flutter/material.dart';

class BodyHeading extends StatelessWidget {
  final String text;
  const BodyHeading({
    super.key,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 18,
        color: UColors.primary,
        fontWeight: FontWeight.w700,
      ),
    );
  }
}

class SmallHeading extends StatelessWidget {
  final String text;
  const SmallHeading({
    super.key,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
          fontWeight: FontWeight.w500,
          color: Color(
            0xff353188,
          ),
          fontSize: 14),
    );
  }
}
