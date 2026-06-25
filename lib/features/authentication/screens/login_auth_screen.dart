import 'package:design/common/widgets/app_button.dart';
import 'package:design/common/widgets/app_logo.dart';
import 'package:design/common/widgets/text_fields.dart';
import 'package:design/features/authentication/widgets/toggle_sec.dart';
import 'package:design/features/authentication/widgets/top_section.dart';
import 'package:design/features/routing_page.dart';
import 'package:design/utils/contstants/assets/app_vector.dart';
import 'package:design/utils/contstants/colors.dart';
import 'package:design/utils/contstants/helpers/device_helper.dart';
import 'package:design/utils/contstants/sizes.dart';
import 'package:design/utils/contstants/texts.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class LoginAuthScreen extends StatelessWidget {
  const LoginAuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            LoginTopSect(),
            Expanded(
              child: Container(
                width: UDeviceHelper.getScreenWidth(context),
                decoration: BoxDecoration(
                  color: UColors.light,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(USizes.borderRadiusLg),
                    topRight: Radius.circular(USizes.borderRadiusLg),
                  ),
                ),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(USizes.paddingScreen),
                  child: Form_section(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
    ;
  }
}

class Form_section extends StatelessWidget {
  const Form_section({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ToggleSec(),
        SizedBox(
          height: USizes.spaceBtwItems,
        ),
        NewInputCard(
            label: "Enter the email",
            controller: TextEditingController(),
            validatorMessage: "Please enter email",
            showValidator: true,
            title: "Email"),
        SizedBox(
          height: USizes.spaceBtwInputFields,
        ),
        NewInputCard(
          label: "Enter the Password",
          controller: TextEditingController(),
          title: "Password",
          password: true,
          validatorMessage: "Please enter password",
          showValidator: true,
        ),
        SizedBox(
          height: USizes.spaceBtwItems,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Checkbox(value: false, onChanged: (value) => {}),
                Text(Utexts.rememberMe,
                    style: Theme.of(context).textTheme.bodyMedium)
              ],
            ),
            TextButton(
                onPressed: () {},
                //  Get.to(ForgotPasswordScreen()),
                child: Text(
                  Utexts.forgetPassword,
                  style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                      color: UColors.buttonPrimary,
                      fontWeight: FontWeight.w600),
                )),
          ],
        ),
        SizedBox(
          height: USizes.spaceBtwItems,
        ),
        AppButton(
          text: Utexts.signIn,
          onPressed: () {
            Get.to(RoutingPage());
          },
        ),
        SizedBox(
          height: USizes.spaceBtwItems,
        ),
        Text(
          "Explore without login",
          style: TextStyle(
            color: Colors.blue,
            fontWeight: FontWeight.w600,
            fontSize: 14.sp,
            decoration: TextDecoration.underline,
            decorationColor: Colors.blue,
          ),
        ),
        SizedBox(
          height: USizes.spaceBtwItems,
        ),
        Row(
          children: [
            Expanded(
              child: Divider(
                thickness: 1,
                color: UColors.grey,
              ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 8),
              child: Text(
                "OR",
                style:
                    TextStyle(fontWeight: FontWeight.w500, color: UColors.grey),
              ),
            ),
            Expanded(
              child: Divider(
                thickness: 1,
                color: UColors.grey,
              ),
            ),
          ],
        ),

        SizedBox(
          height: USizes.spaceBtwSections,
        ),
        AppButton(
          text: "",
          backgroundColor: UColors.light,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(APpVectors.google),
              SizedBox(
                width: USizes.sm,
              ),
              Text(
                "Continue with Google",
                style: TextStyle(
                    color: Colors.black,
                    fontSize: 16,
                    fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),

        SizedBox(
          height: USizes.spaceBtwItems,
        ),
        AppButton(
          text: "",
          backgroundColor: UColors.light,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(APpVectors.facebook),
              SizedBox(
                width: USizes.sm,
              ),
              Text(
                "Continue with Facebook",
                style: TextStyle(
                    color: Colors.black,
                    fontSize: 16,
                    fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
        // form widgets here
      ],
    );
  }
}
