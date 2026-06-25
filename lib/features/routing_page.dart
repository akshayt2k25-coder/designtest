import 'package:design/common/widgets/status_circular_widget.dart';
import 'package:design/features/home/screens/home_Screen.dart';
import 'package:design/features/person/screens/profile.dart';
import 'package:design/utils/contstants/assets/app_images.dart';
import 'package:design/utils/contstants/assets/app_vector.dart';
import 'package:design/utils/contstants/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:iconsax/iconsax.dart'; // for Iconsax icons

class RoutingPage extends StatefulWidget {
  const RoutingPage({super.key});

  @override
  State<RoutingPage> createState() => _RoutingPageState();
}

class _RoutingPageState extends State<RoutingPage> {
  int _selectedIndex = 0;
  var _pages = [
    HomeScreen(),
    Container(
      height: 400,
      width: 300,
      color: Colors.red,
    ),
    Container(
      height: 400,
      width: 300,
      color: Colors.red,
    ),
    Container(
      height: 400,
      width: 300,
      color: Colors.red,
    ),
    ProfilePage()
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: UColors.secondaryBaground,
      body: _pages[_selectedIndex],
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
    );
  }
}

class CustomBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const CustomBottomNavBar({
    Key? key,
    required this.currentIndex,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: NavBarClipper(),
      child: BottomNavigationBar(
        backgroundColor: UColors.white,
        currentIndex: currentIndex,
        onTap: onTap,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        items: [
          BottomNavigationBarItem(
              icon: SvgPicture.asset(
                APpVectors.home,
              ), // marketplace,
              label: "Home"),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              APpVectors.solarreel,
            ), // mark, // community/groups
            label: "Community",
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              APpVectors.solarsho,
            ), // marketplace/store
            label: "Marketplace",
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
                APpVectors.material_symbols_circles), // dark mode
            label: "Dark Mode",
          ),
          BottomNavigationBarItem(
            icon: StatusCircleAvatar(
              imageUrl: UImages.homeSearch, ringWidth: 1,

              // online
            ),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}

class NavBarClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    double radius = 24;

    Path path = Path();

    path.moveTo(0, radius);

    // top-left corner
    path.quadraticBezierTo(0, 0, radius, 0);

    // top line
    path.lineTo(size.width - radius, 0);

    // top-right corner
    path.quadraticBezierTo(size.width, 0, size.width, radius);

    // right side
    path.lineTo(size.width, size.height);

    // bottom side
    path.lineTo(0, size.height);

    // left side
    path.lineTo(0, radius);

    path.close();

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
