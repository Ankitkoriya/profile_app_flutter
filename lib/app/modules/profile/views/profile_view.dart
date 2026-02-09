import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:profile_app/app/data/api/api_endpoints.dart';
import 'package:profile_app/app/data/model/profile_model.dart';
import 'package:profile_app/app/utils/app_colors.dart';
import 'package:profile_app/app/utils/app_images.dart';
import '../controllers/profile_controller.dart';

class ProfileView extends GetView<ProfileController> {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        backgroundColor: AppColors.colorWhite,
        body: Obx(() {
          if (controller.isLoading.value) {
            return Center(
              child: SpinKitSpinningLines(
                color: Color(AppColors.primaryColor),
                size: 35,
                lineWidth: 2,
              ),
            );
          }
          return LayoutBuilder(
            builder: (context, constraints) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    child: SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Stack(
                            children: [
                              // Cover Image
                              SizedBox(
                                height: 172,
                                child: CachedNetworkImage(
                                  imageUrl:
                                      controller
                                              .profileModel
                                              .value
                                              ?.data
                                              .travelogue
                                              .data
                                              .first
                                              .bannerThumb !=
                                          null
                                      ? ApiEndpoints.imageBaseUrl +
                                            controller
                                                .profileModel
                                                .value!
                                                .data
                                                .travelogue
                                                .data
                                                .first
                                                .bannerThumb
                                      : '',
                                  placeholder: (context, url) => Image.asset(
                                    AppImages.imageCover,
                                    fit: BoxFit.cover,
                                  ),
                                  errorWidget: (context, url, error) =>
                                      Image.asset(
                                        AppImages.imageCover,
                                        fit: BoxFit.cover,
                                      ),
                                  fit: BoxFit.cover,
                                  width: double.infinity,
                                ),
                              ),

                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 55,
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Image.asset(
                                      AppImages.iconBack,
                                      width: 16,
                                      height: 16,
                                    ),
                                    Image.asset(
                                      AppImages.iconMore,
                                      width: 16,
                                      height: 16,
                                      color: AppColors.colorWhite,
                                    ),
                                  ],
                                ),
                              ),

                              // Profile Image
                              Padding(
                                padding: const EdgeInsets.only(
                                  top: 125,
                                  left: 10,
                                ),
                                child: Obx(() {
                                  final imageUrl = controller.user?.image ?? '';
                                  return CircleAvatar(
                                    radius: 46,
                                    backgroundColor: AppColors.colorGrey
                                        .withValues(alpha: 0.8),
                                    child: ClipOval(
                                      child: SizedBox(
                                        width: 92,
                                        height: 92,
                                        child: CachedNetworkImage(
                                          imageUrl: imageUrl.isNotEmpty
                                              ? ApiEndpoints.imageBaseUrl +
                                                    imageUrl
                                              : '',
                                          placeholder: (context, url) =>
                                              const Center(
                                                child: SpinKitSpinningLines(
                                                  color: Color(
                                                    AppColors.primaryColor,
                                                  ),
                                                  size: 35,
                                                  lineWidth: 2,
                                                ),
                                              ),
                                          errorWidget: (context, url, error) =>
                                              Image.asset(
                                                AppImages.imageAvatar,
                                                fit: BoxFit.cover,
                                              ),
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ),
                                  );
                                }),
                              ),

                              Positioned(
                                bottom: 0,
                                right: 10,
                                child: InkWell(
                                  onTap: () {},
                                  child: Container(
                                    height: 40,
                                    width: 130,
                                    decoration: BoxDecoration(
                                      color: const Color(0xffE75327),
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceEvenly,
                                      children: [
                                        Image.asset(
                                          AppImages.iconAdd,
                                          color: AppColors.colorWhite,
                                          height: 12,
                                          width: 12,
                                        ),
                                        Text(
                                          'Add Place',
                                          style: TextStyle(
                                            fontSize: 14,
                                            fontFamily: GoogleFonts.montserrat()
                                                .fontFamily,
                                            fontWeight: FontWeight.w700,
                                            color: AppColors.colorWhite,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 8),

                  // Name
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 18.0),
                    child: Obx(() {
                      final user = controller.user;
                      return Text(
                        "${user?.firstName ?? 'John'} ${user?.lastName ?? 'Wick'}",
                        style: TextStyle(
                          fontSize: 16,
                          fontFamily: GoogleFonts.montserrat().fontFamily,
                          color: AppColors.colorBlack,
                          fontWeight: FontWeight.bold,
                        ),
                      );
                    }),
                  ),

                  // Role
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 18.0),
                    child: Obx(() {
                      final user = controller.user;
                      final roleText = (user != null)
                          ? roleValues.reverse[user.role]!
                          : 'Local Guide Level 6';
                      return Text(
                        roleText,
                        style: TextStyle(
                          fontSize: 14,
                          fontFamily: GoogleFonts.montserrat().fontFamily,
                          fontWeight: FontWeight.w600,
                        ),
                      );
                    }),
                  ),

                  const SizedBox(height: 7),

                  // Description
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 18.0),
                    child: Obx(() {
                      return Text(
                        controller.user?.description ??
                            'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor',
                        style: TextStyle(
                          fontSize: 14,
                          fontFamily: GoogleFonts.montserrat().fontFamily,
                          color: AppColors.colorBlack,
                        ),
                      );
                    }),
                  ),

                  const SizedBox(height: 16),

                  // Stats
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Container(
                      height: 80,
                      decoration: BoxDecoration(
                        color: AppColors.colorWhite,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: AppColors.colorGrey,
                          width: 1,
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Obx(
                            () => _statItem(
                              "${controller.user?.travelogueCount ?? 0}",
                              'Travelogues',
                            ),
                          ),
                          Obx(
                            () => _statItem(
                              "${controller.user?.photosCount ?? 0}",
                              'Pictures',
                            ),
                          ),
                          Obx(
                            () => _statItem(
                              "${controller.user?.placesCount ?? 0}",
                              'Places',
                            ),
                          ),
                          Obx(
                            () => _statItem(
                              controller.formatLikes(controller.totalLikes),
                              'Likes',
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),

                  // Tabs
                  TabBar(
                    isScrollable: true,
                    tabAlignment: TabAlignment.start,
                    padding: EdgeInsets.zero,
                    indicatorSize: TabBarIndicatorSize.label,
                    indicatorColor: const Color(AppColors.indicatorColor),
                    labelColor: const Color(AppColors.indicatorColor),
                    unselectedLabelColor: AppColors.colorBlack.withValues(
                      alpha: 0.50,
                    ),
                    labelStyle: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.15,
                      fontFamily: GoogleFonts.montserrat().fontFamily,
                    ),
                    unselectedLabelStyle: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.15,
                      fontFamily: GoogleFonts.montserrat().fontFamily,
                    ),
                    tabs: [
                      Obx(() {
                        final count =
                            controller
                                .profileModel
                                .value
                                ?.data
                                .photos
                                .data
                                .length ??
                            0;
                        return _tabWithCount(title: 'Photos', count: count);
                      }),

                      _tabWithCount(title: 'Travelogues', count: 0),
                      _tabWithCount(title: 'Places', count: 0),
                      _tabWithCount(title: 'Reviews', count: 0),
                    ],
                  ),

                  Expanded(
                    child: TabBarView(
                      children: [
                        _photosTab(),
                        _traveloguesTab(),
                        _placesTab(),
                        _reviewsTab(),
                      ],
                    ),
                  ),
                ],
              );
            },
          );
        }),
      ),
    );
  }

  Widget _statItem(String value, String label) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          value,
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 22,
            fontFamily: GoogleFonts.montserrat().fontFamily,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: 14,
            fontFamily: GoogleFonts.montserrat().fontFamily,
          ),
        ),
      ],
    );
  }

  Widget _photosTab() {
    return Obx(() {
      final photosData = controller.profileModel.value?.data.photos.data ?? [];
      return GridView.builder(
        padding: const EdgeInsets.all(12),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 4,
          mainAxisSpacing: 4,
        ),
        itemCount: photosData.length,
        itemBuilder: (context, index) {
          final item = photosData[index];
          return ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: CachedNetworkImage(
              imageUrl: ApiEndpoints.imageBaseUrl + item.media,
              placeholder: (context, url) => const Center(
                child: Center(
                  child: SpinKitSpinningLines(
                    color: Color(AppColors.primaryColor),
                    size: 35,
                    lineWidth: 2,
                  ),
                ),
              ),
              errorWidget: (context, url, error) =>
                  Image.asset(AppImages.imageAvatar, fit: BoxFit.cover),
              fit: BoxFit.cover,
            ),
          );
        },
      );
    });
  }

  Widget _traveloguesTab() {
    return Obx(() {
      final travelogues =
          controller.profileModel.value?.data.travelogue.data ?? [];
      return ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: travelogues.length,
        itemBuilder: (context, index) {
          final item = travelogues[index];
          return Card(
            child: ListTile(
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: CachedNetworkImage(
                  imageUrl: ApiEndpoints.imageBaseUrl + item.bannerThumb,
                  width: 50,
                  height: 50,
                  fit: BoxFit.cover,
                  placeholder: (context, url) => const Center(
                    child: Center(
                      child: SpinKitSpinningLines(
                        color: Color(AppColors.primaryColor),
                        size: 35,
                        lineWidth: 2,
                      ),
                    ),
                  ),
                  errorWidget: (context, url, error) =>
                      Image.asset(AppImages.imageAvatar, fit: BoxFit.cover),
                ),
              ),
              title: Text(
                item.name,
                style: TextStyle(
                  fontFamily: GoogleFonts.montserrat().fontFamily,
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                ),
              ),
              subtitle: Text(
                item.subTitle,
                style: TextStyle(
                  fontFamily: GoogleFonts.montserrat().fontFamily,
                  fontWeight: FontWeight.w500,
                  fontSize: 12,
                ),
              ),
            ),
          );
        },
      );
    });
  }

  Widget _placesTab() {
    return Obx(() {
      final placesData = controller.profileModel.value?.data.places.data ?? [];
      return ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: placesData.length,
        itemBuilder: (context, index) {
          final place = placesData[index];
          return ListTile(
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: CachedNetworkImage(
                imageUrl: ApiEndpoints.imageBaseUrl + place.bannerThumb,
                width: 50,
                height: 50,
                fit: BoxFit.cover,
                placeholder: (context, url) => const Center(
                  child: Center(
                    child: SpinKitSpinningLines(
                      color: Color(AppColors.primaryColor),
                      size: 35,
                      lineWidth: 2,
                    ),
                  ),
                ),
                errorWidget: (context, url, error) =>
                    Image.asset(AppImages.imageAvatar, fit: BoxFit.cover),
              ),
            ),
            title: Text(
              place.name,
              style: TextStyle(fontFamily: GoogleFonts.montserrat().fontFamily),
            ),
            subtitle: Text(
              '${place.city}, ${place.state}',
              style: TextStyle(fontFamily: GoogleFonts.montserrat().fontFamily),
            ),
          );
        },
      );
    });
  }

  Widget _reviewsTab() => Center(
    child: Text(
      'Reviews',
      style: TextStyle(
        fontFamily: GoogleFonts.montserrat().fontFamily,
        fontSize: 18,
      ),
    ),
  );

  Widget _tabWithCount({required String title, required int count}) {
    return Tab(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(title),
          if (count > 0) ...[
            const SizedBox(width: 6),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
              decoration: BoxDecoration(
                color: Color(AppColors.primaryColor),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                count.toString(),
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: AppColors.colorWhite,
                  fontFamily: GoogleFonts.montserrat().fontFamily,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
