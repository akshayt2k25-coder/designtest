import 'package:design/utils/contstants/colors.dart';
import 'package:design/utils/contstants/shadow.dart';
import 'package:design/utils/contstants/sizes.dart';
import 'package:design/utils/contstants/theme/app_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    this.onPressed,
    required this.text,
    this.style,
    this.disabledStyle,
    this.textStyle = appButton,
    this.width,
    this.height = USizes.buttonHeight,
    this.busy = false,
    this.shadow = false,
    this.border = false,
    this.padding = 0.0,
    this.iconData,
    this.backgroundColor,
    this.borderRadius,
    this.child,
  });

  final VoidCallback? onPressed;
  final String text;
  final ButtonStyle? style;
  final ButtonStyle? disabledStyle;
  final TextStyle textStyle;
  final double? width;
  final double padding;
  final double? height;
  final bool busy;
  final bool shadow;
  final bool border;
  final Widget? child;
  final IconData? iconData;
  final BorderRadiusGeometry? borderRadius;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: shadow ? BoxDecoration(boxShadow: [AppShadows.shadow]) : null,
      child: TextButton(
        onPressed: !busy ? onPressed : null,
        style: TextButton.styleFrom(
          backgroundColor: backgroundColor ?? UColors.buttonPrimary,
          elevation: 0,
          padding: const EdgeInsets.all(USizes.md),
          shape: RoundedRectangleBorder(
            borderRadius:
                borderRadius ?? BorderRadius.circular(USizes.buttonRadius),
            side: BorderSide(
              color: Color(0xffEFF0F6),
              width: 1.0,
            ),
          ),
          foregroundColor: Colors.black,
        ),
        child: SizedBox(
          width: width,
          height: height,
          child: Center(
            child: !busy
                ? child == null
                    ? Padding(
                        padding: EdgeInsets.symmetric(horizontal: padding),
                        child: iconData != null
                            ? Icon(iconData, color: UColors.light, size: 22.sp)
                            : Text(
                                text,
                                textAlign: TextAlign.center,
                                style: textStyle,
                              ),
                      )
                    : child
                : SizedBox(
                    height: height,
                    width: height,
                    child: Padding(
                      padding: EdgeInsets.all(height! > 40 ? 16.0 : 8),
                      child: CircularProgressIndicator(
                        strokeWidth: 1,
                        color: textStyle.color,
                      ),
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}
