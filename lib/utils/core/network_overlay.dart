import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/network_controller.dart';
import '../../theme/app_colors.dart';
import '../constants/app_constant_ui/universal_button.dart';
import '../constants/app_constant_ui/universal_text.dart';

class NetworkOverlay extends StatelessWidget {
  final Widget child;

  const NetworkOverlay({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<NetworkController>();

    return Scaffold(
      backgroundColor: ColorPalette.greenish,
      body: Obx(
        () => Stack(
          children: [
            child,
            if (!controller.isOnline.value)
              Container(
                color: ColorPalette.greenish,
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: Get.width * 0.3,
                          height: Get.height * 0.13,
                          decoration: BoxDecoration(
                            color: ColorPalette.lightSecondaryColor,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Icon(
                            Icons.wifi_off,
                            color: ColorPalette.whiteColor,
                            size: 60,
                          ),
                        ),
                        SizedBox(height: Get.height * 0.035),
                        UniversalText(
                          text: "No internet connection",
                          fontSize: 20,
                          color: ColorPalette.primaryColor,
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: Get.height * 0.01),
                        UniversalText(
                          text:
                              "Please check your internet connection\nand try again",
                          fontSize: 15,
                          color: ColorPalette.secondaryColor,
                          fontWeight: FontWeight.w600,
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: Get.height * 0.05),
                        UniversalButton(
                          onPressed: () {
                            controller.retryCurrentRoute();
                          },
                          text: "Retry",
                        ),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
