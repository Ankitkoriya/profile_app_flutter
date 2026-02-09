import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:profile_app/app/utils/app_colors.dart';

import '../controllers/places_controller.dart';

class PlacesView extends GetView<PlacesController> {
  const PlacesView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.colorWhite,
      appBar: AppBar(
        backgroundColor: AppColors.colorWhite,
        title: Text(
          'PlacesView',
          style: TextStyle(fontFamily: GoogleFonts.montserrat().fontFamily),
        ),
        centerTitle: true,
      ),
      body: Center(
        child: Text(
          'PlacesView is working',
          style: TextStyle(
            fontSize: 20,
            fontFamily: GoogleFonts.montserrat().fontFamily,
          ),
        ),
      ),
    );
  }
}
