import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../utils/app_colors.dart';
import '../controllers/tours_controller.dart';

class ToursView extends GetView<ToursController> {
  const ToursView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.colorWhite,
      appBar: AppBar(
        backgroundColor: AppColors.colorWhite,
        title: Text(
          'ToursView',
          style: TextStyle(fontFamily: GoogleFonts.montserrat().fontFamily),
        ),
        centerTitle: true,
      ),
      body: Center(
        child: Text(
          'ToursView is working',
          style: TextStyle(
            fontSize: 20,
            fontFamily: GoogleFonts.montserrat().fontFamily,
          ),
        ),
      ),
    );
  }
}
