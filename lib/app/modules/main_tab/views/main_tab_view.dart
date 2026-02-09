import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:profile_app/app/modules/home/views/home_view.dart';
import 'package:profile_app/app/modules/more/views/more_view.dart';
import 'package:profile_app/app/modules/places/views/places_view.dart';
import 'package:profile_app/app/modules/profile/controllers/profile_controller.dart';
import 'package:profile_app/app/modules/profile/views/profile_view.dart';
import 'package:profile_app/app/modules/tours/views/tours_view.dart';
import '../controllers/main_tab_controller.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_images.dart';

class MainTabView extends GetView<MainTabController> {
  const MainTabView({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(ProfileController());

    return Obx(() {
      return Scaffold(
        body: _pages[controller.currentIndex.value],
        bottomNavigationBar: BottomNavigationBar(
          backgroundColor: AppColors.colorWhite,
          currentIndex: controller.currentIndex.value,
          onTap: controller.changeTab,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: Color(AppColors.primaryColor),
          unselectedItemColor: AppColors.colorBlack.withValues(alpha: 0.6),
          selectedFontSize: 12,
          unselectedFontSize: 12,
          selectedLabelStyle: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            fontFamily: GoogleFonts.montserrat().fontFamily,
          ),
          unselectedLabelStyle: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w400,
            fontFamily: GoogleFonts.montserrat().fontFamily,
          ),
          items: [
            _buildItem(
              icon: AppImages.iconHome,
              activeIcon: AppImages.iconActiveHome,
              label: 'Home',
            ),
            _buildItem(
              icon: AppImages.iconTours,
              activeIcon: AppImages.iconActiveTours,
              label: 'Tours',
            ),
            _buildItem(
              icon: AppImages.iconPlaces,
              activeIcon: AppImages.iconActivePlaces,
              label: 'Places',
            ),
            _buildItem(
              icon: AppImages.iconProfile,
              activeIcon: AppImages.iconActiveProfile,
              label: 'Profile',
            ),
            _buildItem(
              icon: AppImages.iconMore,
              activeIcon: AppImages.iconMore,
              label: 'More',
            ),
          ],
        ),
      );
    });
  }

  BottomNavigationBarItem _buildItem({
    required String icon,
    required String activeIcon,
    required String label,
  }) {
    return BottomNavigationBarItem(
      icon: ImageIcon(AssetImage(icon), size: 18),
      activeIcon: ImageIcon(AssetImage(activeIcon), size: 18),
      label: label,
    );
  }

  // Pages for tabs
  final List<Widget> _pages = const [
    HomeView(),
    ToursView(),
    PlacesView(),
    ProfileView(),
    MoreView(),
  ];
}
