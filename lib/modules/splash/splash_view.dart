import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/splash_controller.dart';
import '../../theme/app_colors.dart';
import '../../utils/constants/app_constants/app_images.dart';

class SplashView extends GetView<SplashController> {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          color: ColorPalette.greenish,
        ),
        child: ScaleTransition(
          scale: controller.animation,
          child: Center(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(AppImages.logo, height: Get.height * 0.25),
            ),
          ),
        ),
      ),
    );
  }
}
