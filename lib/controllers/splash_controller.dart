import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../modules/recording_playing.dart';
import '../routes/app_routes.dart';
import '../utils/constants/app_constants/app_strings.dart';

class SplashController extends GetxController with GetTickerProviderStateMixin {
  late final AnimationController controller = AnimationController(
    duration: const Duration(seconds: 2),
    vsync: this,
  );
  late final Animation<double> animation = CurvedAnimation(
    parent: controller,
    curve: Curves.fastOutSlowIn,
  );

  @override
  void onInit() {
    super.onInit();
    controller.forward().then((value) => check());
  }

  @override
  void dispose() {
    super.dispose();
    controller.dispose();
  }

  void check() async {
    if (box.read('Token') != null) {
      if (box.read("userRole") == "broker") {
        Get.offNamedUntil(AppRoutes.parties, (route) => false);
      } else {
        Get.offNamedUntil(AppRoutes.home, (route) => false);
      }
    } else {
      //Get.to(VoiceNotePage());
      Get.offNamedUntil(AppRoutes.signIn, (route) => false);
    }
  }
}
