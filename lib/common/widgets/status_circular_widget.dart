import 'package:flutter/material.dart';

class StatusCircleAvatar extends StatelessWidget {
  final String imageUrl;
  final double radius;
  final Color ringColor;
  final double ringWidth;

  const StatusCircleAvatar({
    Key? key,
    required this.imageUrl,
    this.radius = 15,
    this.ringColor = Colors.blue,
    this.ringWidth = 3,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: radius * 2 + ringWidth * 2,
      height: radius * 2 + ringWidth * 2,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: ringColor,
          width: ringWidth,
        ),
      ),
      child: CircleAvatar(
        radius: radius,
        backgroundImage: AssetImage(imageUrl),
      ),
    );
  }
}
