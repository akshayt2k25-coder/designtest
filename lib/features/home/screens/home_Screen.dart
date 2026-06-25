import 'package:design/common/custom_shapes/rounded_container.dart';
import 'package:design/common/widgets/app_button.dart';
import 'package:design/common/widgets/app_logo.dart';
import 'package:design/common/widgets/curved_image_container.dart';
import 'package:design/common/widgets/status_circular_widget.dart';
import 'package:design/features/home/screens/social_card.dart';
import 'package:design/features/home/screens/widget/chip_section.dart';
import 'package:design/features/home/screens/widget/group_card.dart';
import 'package:design/features/home/screens/widget/icon_card.dart';
import 'package:design/utils/contstants/assets/app_images.dart';
import 'package:design/utils/contstants/assets/app_vector.dart';
import 'package:design/utils/contstants/colors.dart';
import 'package:design/utils/contstants/helpers/device_helper.dart';
import 'package:design/utils/contstants/sizes.dart';
import 'package:design/utils/contstants/texts.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:iconsax/iconsax.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});
  List<Map> images = [
    {
      "bg":
          "https://www.bing.com/th/id/OIP.Ydvbys4TVRKLylO2428XUgHaJT?w=193&h=242&c=8&rs=1&qlt=90&o=6&dpr=1.5&pid=3.1&rm=2",
      "title": "Add Thoughts",
    },
    {
      "title": "Erica Sinclair",
      "bg":
          "https://tse2.mm.bing.net/th/id/OIP.mBG2u0tkUnzWrJvgUCtIngHaE8?cb=thfvnextfalcon2&rs=1&pid=ImgDetMain&o=7&rm=3",
    },
    {
      "title": "Will Byers",
      "bg":
          "https://a-static.besthdwallpaper.com/morning-yoga-wallpaper-3554x1999-78799_53.jpg",
    },
    {
      "title": "Nandhijiir",
      "bg":
          "https://tse2.mm.bing.net/th/id/OIP.mBG2u0tkUnzWrJvgUCtIngHaE8?cb=thfvnextfalcon2&rs=1&pid=ImgDetMain&o=7&rm=3",
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: UColors.secondaryBaground,
      body: SafeArea(
          child: Column(
        children: [
          HomeHeader(),
          Expanded(
              child: SingleChildScrollView(
            child: Container(
              width: UDeviceHelper.getScreenWidth(context),
              padding: EdgeInsets.all(USizes.paddingScreen),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CrieteriaSec(images: images),
                  SizedBox(
                    height: USizes.spaceBtwSections,
                  ),
                  chipSection(),
                  SizedBox(
                    height: USizes.spaceBtwSections,
                  ),
                  SocialPostCard(
                    userName: "Anna Mary",
                    postText:
                        "Hey pals ✨ Happy to share that I've completed a set of yoga-themed photos, flowing with calming hues and mindful vibrations 💮🧘‍♀️",
                    imageUrls: [
                      "https://tse2.mm.bing.net/th/id/OIP.mBG2u0tkUnzWrJvgUCtIngHaE8?cb=thfvnextfalcon2&rs=1&pid=ImgDetMain&o=7&rm=3",
                      "https://tse2.mm.bing.net/th/id/OIP.mBG2u0tkUnzWrJvgUCtIngHaE8?cb=thfvnextfalcon2&rs=1&pid=ImgDetMain&o=7&rm=3",
                      "https://a-static.besthdwallpaper.com/morning-yoga-wallpaper-3554x1999-78799_53.jpg",
                    ],
                    likes: 361000,
                    comments: 3400,
                    shares: 46,
                    previewComment:
                        "Mark Ramos: Great work! Well done girl. 👏🏻",
                  ),
                  SocialPostCard(
                    userName: "Anna Mary",
                    postText:
                        "Hey pals ✨ Happy to share that I've completed a set of yoga-themed photos, flowing with calming hues and mindful vibrations 💮🧘‍♀️",
                    likes: 361000,
                    comments: 3400,
                    shares: 46,
                    reaction: "star",
                  ),
                  SizedBox(
                    height: USizes.spaceBtwSections,
                  ),
                  Row(
                    children: [
                      Text(
                        "Communities you might like",
                        style: Theme.of(context)
                            .textTheme
                            .titleMedium!
                            .copyWith(fontSize: 18),
                      ),
                      Spacer(),
                      Text(
                        "See all",
                        style: Theme.of(context)
                            .textTheme
                            .titleMedium!
                            .copyWith(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                                color: UColors.buttonPrimary),
                      )
                    ],
                  ),
                  SizedBox(
                    height: USizes.spaceBtwItems,
                  ),
                  SizedBox(
                    height: 250,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: 4,
                      separatorBuilder: (_, __) => const SizedBox(width: 16),
                      itemBuilder: (context, index) {
                        return SizedBox(
                          width: 310, // Give each card a width
                          child: GroupCard(
                            imageUrl:
                                "https://tse1.mm.bing.net/th/id/OIP.q3vBfSXOUhuasgys76CcCgHaE8?cb=thfvnextfalcon2&rs=1&pid=ImgDetMain&o=7&rm=3",
                            title: "Inner Peace",
                            members: "27.1k",
                            postsPerDay: "10",
                            onJoin: () {
                              debugPrint("Join group tapped");
                            },
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ))
        ],
      )),
    );
  }
}

class CrieteriaSec extends StatelessWidget {
  const CrieteriaSec({
    super.key,
    required this.images,
  });

  final List<Map> images;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 240.h,
      width: double.infinity,
      child: ListView.builder(
        padding: EdgeInsets.all(0),
        physics: const BouncingScrollPhysics(),
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) => CurvedImageContainer(
          imageUrl: images[index]["bg"],
          buttonText: images[index]["title"],
          onPressed: () {
            print("Tapped ${images[index]["title"]}");
          },
        ),
        itemCount: images.length,
      ),
    );
  }
}

class HomeHeader extends StatelessWidget {
  const HomeHeader({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      // height: 240.h,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(USizes.borderRadiusLg),
          bottomRight: Radius.circular(USizes.borderRadiusLg),
        ),
      ),
      child: Stack(
        children: [
          Column(
            children: [
              Container(
                color: UColors.primary,
                height: 100.h,
                padding: EdgeInsets.symmetric(
                  horizontal: USizes.paddingScreen,
                  vertical: USizes.lg,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        AppLogo(),
                        Spacer(),
                        URoundedContainer(
                          child: Icon(
                            Icons.search,
                            color: UColors.buttonPrimary,
                          ),
                        ),
                        SizedBox(
                          width: 5,
                        ),
                        URoundedContainer(
                          child: Icon(
                            Icons.notifications,
                            color: UColors.buttonPrimary,
                          ),
                        ),
                        SizedBox(
                          width: 5,
                        ),
                        URoundedContainer(
                          child: Icon(
                            Icons.message,
                            color: UColors.buttonPrimary,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: USizes.spaceBtwSections,
              ),
              Padding(
                padding: const EdgeInsets.all(USizes.paddingScreen),
                child: Row(
                  children: [
                    Expanded(
                      child: AppButton(
                        text: "",
                        height: 20,
                        backgroundColor: UColors.light,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SvgPicture.asset(APpVectors.createPost),
                            SizedBox(
                              width: USizes.sm,
                            ),
                            Text(
                              "Create a Post",
                              style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(
                      width: USizes.md,
                    ),
                    Expanded(
                      child: AppButton(
                        text: "",
                        height: 20,
                        backgroundColor: UColors.light,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SvgPicture.asset(APpVectors.liveVideo),
                            SizedBox(
                              width: USizes.sm,
                            ),
                            Text(
                              "Live Video",
                              style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Positioned(
              top: 80.h,
              left: USizes.spaceBtwSections,
              right: USizes.spaceBtwSections,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    // INPUT ICON (optional)
                    StatusCircleAvatar(
                      imageUrl: UImages.homeSearch, ringWidth: 0,

                      // online
                    ),

                    const SizedBox(width: 10),

                    // TEXT FIELD
                    Expanded(
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: "What would you like to do Sir?",
                          hintStyle: Theme.of(context)
                              .textTheme
                              .bodySmall!
                              .copyWith(
                                  fontSize: 13.sp, color: Color(0xff9F9F9F)),
                          border: InputBorder.none,
                          isDense: true,
                        ),
                      ),
                    ),

                    // RIGHT BUTTON (AI badge)
                    Row(
                      children: const [
                        Text(
                          "Ariven AI",
                          style: TextStyle(
                            color: Colors.blue,
                            fontWeight: FontWeight.w600,
                            fontSize: 13,
                          ),
                        ),
                        SizedBox(width: 4),
                        Icon(
                          Icons.auto_awesome,
                          size: 14,
                          color: Colors.blue,
                        ),
                      ],
                    ),
                  ],
                ),
              ))
        ],
      ),
    );
  }
}
