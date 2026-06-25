import 'package:design/common/custom_shapes/rounded_container.dart';
import 'package:design/common/widgets/status_circular_widget.dart';
import 'package:design/features/person/screens/widget/about_section.dart';
import 'package:design/features/person/screens/widget/jobcard.dart';
import 'package:design/features/person/screens/widget/side_bar_button.dart';
import 'package:design/features/person/screens/widget/texts/profile_texts.dart';
import 'package:design/utils/contstants/assets/app_images.dart';
import 'package:design/utils/contstants/assets/app_vector.dart';
import 'package:design/utils/contstants/colors.dart';
import 'package:design/utils/contstants/helpers/device_helper.dart';
import 'package:design/utils/contstants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:iconsax/iconsax.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Stack(
          children: [
            SafeArea(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: USizes.paddingScreen),
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        stops: [
                          0.0,
                          0.07,
                          0.55,
                          0.8,
                          1.0,
                        ],
                        colors: [
                          UColors.primary, // Dark blue
                          Color(0xFF2B2E83), // Medium blue

                          Color(0xFFEAEAF7), // Light lavender
                          Color(0xFFEAEAF7), // Almost white
                          Colors.white, // Full white
                        ],
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        profileTopSec(),
                        BasicInfoSec(),
                        const SizedBox(height: USizes.spaceBtwItems),
                        BodyHeading(
                          text: 'Contact',
                        ),
                        Divider(
                          color: UColors.grey,
                          thickness: .2,
                        ),
                        Row(
                          children: [
                            Expanded(
                              child: AboutSection(
                                subTitle: "Suite 212, Workafella",
                                title: "Email",
                              ),
                            ),
                            Expanded(
                              child: AboutSection(
                                subTitle: "(454) 726-0592",
                                title: "Phone Number  ",
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: USizes.spaceBtwItems),
                        AboutSection(
                          subTitle: "Suite 212, Workafella",
                          title: "Address ",
                        ),
                        const SizedBox(height: USizes.spaceBtwItems),
                        AboutSection(
                          subTitle: "Los Angeles, California, United States",
                          title: "Location ",
                        ),
                        const SizedBox(height: USizes.spaceBtwItems),
                        BodyHeading(
                          text: 'Experience',
                        ),
                        const SizedBox(height: USizes.spaceBtwItems),
                        JobCard(
                          role: "Lead Product",
                          company: "Cness INC",
                          dateRange: "Mar 18 - Apr 18",
                          location: "Los Angeles, California",
                          responsibilities: [
                            "Develop user flows based on target personas",
                            "Brainstorm user interface concepts",
                          ],
                          logoUrl:
                              "https://thfvnext.bing.com/th/id/OIP.DgIkTESwfgievLBa-jEv4gHaFb?w=108&h=108&c=1&bgcl=4d2d74&r=0&o=7&dpr=1.5&pid=ImgRC&rm=3", // company logo here
                        ),
                        Divider(
                          color: UColors.grey,
                          thickness: .2,
                        ),
                        JobCard(
                          role: "Lead Product",
                          company: "Cness INC",
                          dateRange: "Mar 18 - Apr 18",
                          location: "Los Angeles, California",
                          responsibilities: [
                            "Develop user flows based on target personas",
                            "Brainstorm user interface concepts",
                          ],
                          logoUrl:
                              "https://thfvnext.bing.com/th/id/OIP.DgIkTESwfgievLBa-jEv4gHaFb?w=108&h=108&c=1&bgcl=4d2d74&r=0&o=7&dpr=1.5&pid=ImgRC&rm=3", // company logo here
                        ),
                        BodyHeading(
                          text: 'Education',
                        ),
                        const SizedBox(height: USizes.spaceBtwItems),
                        JobCard(
                          role: "Lead Product",
                          company: "Cness INC",
                          dateRange: "Mar 18 - Apr 18",
                          location: "Los Angeles, California",
                          responsibilities: [
                            "Develop user flows based on target personas",
                            "Brainstorm user interface concepts",
                          ],
                          logoUrl:
                              "https://thfvnext.bing.com/th/id/OIP.DgIkTESwfgievLBa-jEv4gHaFb?w=108&h=108&c=1&bgcl=4d2d74&r=0&o=7&dpr=1.5&pid=ImgRC&rm=3", // company logo here
                        ),
                        Divider(
                          color: UColors.grey,
                          thickness: .2,
                        ),
                        JobCard(
                          role: "Lead Product",
                          company: "Cness INC",
                          dateRange: "Mar 18 - Apr 18",
                          location: "Los Angeles, California",
                          responsibilities: [
                            "Develop user flows based on target personas",
                            "Brainstorm user interface concepts",
                          ],
                          logoUrl:
                              "https://thfvnext.bing.com/th/id/OIP.DgIkTESwfgievLBa-jEv4gHaFb?w=108&h=108&c=1&bgcl=4d2d74&r=0&o=7&dpr=1.5&pid=ImgRC&rm=3", // company logo here
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              right: -67,
              top: UDeviceHelper.getScreenHeight(context) / 2 + 10,
              child: SidebarButton(
                label: "Best Practise",
                icon: Iconsax.arrow_up, // triangle/arrow icon
                onTap: () => print("Best Practise tapped"),
              ),
            ),
            Positioned(
              right: -67,
              top: UDeviceHelper.getScreenHeight(context) / 2 + 200,
              child: SidebarButton(
                label: "Communities",
                icon: Iconsax.arrow_up, // triangle/arrow icon
                onTap: () => print("Best Practise tapped"),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Column profileTopSec() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _circleButton(Icons.arrow_back, "Back"),
            URoundedContainer(
              child: Icon(
                Icons.share,
                color: UColors.buttonPrimary,
              ),
            ),
          ],
        ),

        const SizedBox(height: USizes.spaceBtwItems),

        Center(
          child: StatusCircleAvatar(
            radius: 56, ringColor: UColors.white,
            imageUrl: UImages.homeSearch, ringWidth: 6,

            // online
          ),
        ),
        const SizedBox(height: USizes.spaceBtwItems),

        /// NAME + VERIFIED
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Text(
              "Nandhiji",
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            SizedBox(width: 6),
            Icon(Icons.verified, color: Colors.blue, size: 20),
          ],
        ),

        const SizedBox(height: 4),

        Center(
          child: const Text(
            "Yoga Master | Environmentalist",
            style: TextStyle(
                color: Colors.white, fontSize: 16, fontWeight: FontWeight.w400),
          ),
        ),

        const SizedBox(height: 10),

        /// QUOTE
        Text(
          '"Building spaces for people to learn and connect. Powered by design and technology."',
          textAlign: TextAlign.center,
          style: TextStyle(
            height: 2,
            color: Colors.white,
            fontSize: 14,
          ),
        ),

        const SizedBox(height: 20),

        /// SOCIAL BUTTONS
        Container(
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration(
              color: const Color(0xff291B8933),
              borderRadius: BorderRadius.circular(USizes.borderRadiusMd)),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _socialButton(APpVectors.whatsapp, "Whatsapp"),
              _socialButton(APpVectors.facebook, "Facebook"),
              _socialButton(APpVectors.ticktock, "Tiktok"),
              _socialButton(APpVectors.website, "Website"),
            ],
          ),
        ),
      ],
    );
  }

  /// BACK / SHARE BUTTON
  Widget _circleButton(IconData icon, [String? text]) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: Color(0xffF1F4F5),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.black, size: 18),
          if (text != null) ...[
            const SizedBox(width: 5),
            Text(text, style: const TextStyle(color: Colors.black)),
          ]
        ],
      ),
    );
  }

  /// SOCIAL BUTTON
  Widget _socialButton(String image, String label) {
    return Column(
      children: [
        SvgPicture.asset(
          image,
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: const TextStyle(
              color: Colors.white, fontWeight: FontWeight.w400, fontSize: 14),
        )
      ],
    );
  }
}

class BasicInfoSec extends StatelessWidget {
  const BasicInfoSec({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: USizes.spaceBtwSections),
        BodyHeading(
          text: 'Basic Info',
        ),
        Divider(
          color: UColors.white,
        ),
        SmallHeading(
          text: "Interest",
        ),
        const SizedBox(height: USizes.spaceBtwItems),
        Wrap(
          spacing: 8,
          children: const [
            _chip("Walking"),
            _chip("Trekking"),
            _chip("Yoga"),
          ],
        ),
        const SizedBox(height: USizes.spaceBtwSections),
        SmallHeading(
          text: "Professions",
        ),
        const SizedBox(height: USizes.spaceBtwItems),
        Wrap(
          spacing: 8,
          children: const [
            _chip("Designing"),
            _chip("Teacher"),
          ],
        ),
      ],
    );
  }
}

/// CHIP WIDGET
class _chip extends StatelessWidget {
  final String text;
  const _chip(this.text);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFF4A3FD0),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: const TextStyle(color: Colors.white),
      ),
    );
  }
}
