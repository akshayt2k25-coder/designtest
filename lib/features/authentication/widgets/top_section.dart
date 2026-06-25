import 'package:design/common/widgets/app_logo.dart';
import 'package:design/utils/contstants/colors.dart';
import 'package:design/utils/contstants/sizes.dart';
import 'package:design/utils/contstants/texts.dart';
import 'package:flutter/material.dart';

class LoginTopSect extends StatelessWidget {
  const LoginTopSect({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: USizes.paddingScreen,
        vertical: USizes.lg,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppLogo(),
          const SizedBox(height: USizes.spaceBtwSections),
          Text(
            Utexts.loginTitle,
            style: Theme.of(context)
                .textTheme
                .headlineLarge!
                .apply(color: UColors.white),
          ),
          const SizedBox(height: USizes.spaceBtwItems),
          Text(
            Utexts.loginSubTitle,
            style: Theme.of(context)
                .textTheme
                .bodyMedium!
                .apply(color: UColors.white),
          ),
        ],
      ),
    );
  }
}
