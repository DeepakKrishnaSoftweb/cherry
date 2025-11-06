import 'package:cherry/utils/constants/app_constant_ui/universal_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

import '../../../theme/app_colors.dart';

class UiConstants {
  /// App Snack Bar
  static snackBar({required String title, required String message}) {
    return Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: ColorPalette.primaryColor.withOpacity(0.1),
      borderRadius: 20,
      margin: const EdgeInsets.all(15),
      colorText: Colors.white,
      duration: const Duration(seconds: 2),
      isDismissible: true,
      forwardAnimationCurve: Curves.easeOutBack,
      titleText: UniversalText(
        text: title,
        fontSize: 18,
      ),
      messageText: UniversalText(
        text: message,
        fontSize: 16,
      ),
    );
  }

  /// App dark Snack Bar
  static snackBarDark({required String title, required String message,void Function(GetSnackBar)? onTap,Duration? duration}) {
    return Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.BOTTOM,
      onTap: onTap,
      backgroundColor: ColorPalette.primaryColor,
      borderRadius: 20,
      margin: const EdgeInsets.all(15),
      colorText: Colors.white,
      duration: duration ?? const Duration(seconds: 2),
      isDismissible: true,
      forwardAnimationCurve: Curves.easeOutBack,
      titleText: UniversalText(
        text: title,
        fontSize: 18,
        color: ColorPalette.whiteColor,
      ),
      messageText: UniversalText(
        text: message,
        fontSize: 16,color: ColorPalette.whiteColor,
      ),
    );
  }

  /// App Error Snack Bar
  static errorSnackBar({required String title, required String message}) {
    return Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.BOTTOM,
      // backgroundColor: ColorPalette.primaryColor.withOpacity(0.1),
      backgroundColor: Colors.red.withOpacity(0.2),
      borderRadius: 20,
      margin: const EdgeInsets.all(15),
      colorText: Colors.white,
      duration: const Duration(seconds: 2),
      isDismissible: true,
      forwardAnimationCurve: Curves.easeOutBack,
      titleText: UniversalText(
        text: title,
        color: Colors.red,
        fontSize: 18,
      ),
      messageText: UniversalText(
        text: message,
        color: Colors.red,
        fontSize: 16,
      ),
    );
  }

  /// App Loader
  static appLoader() {
    return Container(
        height: Get.height,
        width: Get.width,
        color: ColorPalette.whiteColor.withOpacity(0.6),
        child: Center(
            child: Container(
                height: Get.height * 0.15,
                width: Get.width * 0.3,
                padding: const EdgeInsets.all(40),
                color: Colors.transparent,
                // decoration: BoxDecoration(
                //     color: ColorPalette.whiteColor.withOpacity(0.3),
                //     borderRadius: BorderRadius.circular(15)),
                child: LoadingAnimationWidget.staggeredDotsWave(
                    color: ColorPalette.primaryColor, size: 50))));
  }

  /// App Table Header
  static tableHeaderText({required String title}) {
    return UniversalText(
      text: title,
      fontSize: 16,
      textAlign: TextAlign.center,
      color: ColorPalette.whiteColor,
    );
  }

  /// App Table Rows
  static tableRowText({required String title}) {
    return Center(
      child: UniversalText(
        text: title,
        fontSize: 16,
        textAlign: TextAlign.center,
        color: ColorPalette.primaryColor,
      ),
    );
  }

  // /// App Dialog
  // static appDialog(
  //     {required BuildContext context,
  //     required DialogType dialogType,
  //     required String body,
  //     required String title,
  //     String? description,
  //     required Function onOkTap,required Function onCancelTap}) {
  //   return AwesomeDialog(
  //     context: context,
  //     animType: AnimType.scale,
  //     dialogType: dialogType,
  //     body: Center(
  //       child: UniversalText(
  //         text: body,
  //         fontSize: 16,
  //         textAlign: TextAlign.center,
  //       ),
  //     ),
  //     title: title,
  //     desc: description ?? "",
  //     btnOkColor: Colors.green,
  //     btnCancelColor: ColorPalette.primaryColor,
  //     btnOkOnPress: () => onOkTap,
  //     btnCancelOnPress: () => onCancelTap
  //   )..show();
  // }
}
