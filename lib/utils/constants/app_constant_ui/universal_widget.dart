import 'package:cherry/utils/constants/app_constant_ui/universal_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../theme/app_colors.dart';

class UiConstantsWidget {
  Widget richText({
    required BuildContext context,
    required String title,
    required String value,
    required bool isChangeColor,
  }) {
    return RichText(
      text: TextSpan(
        style: TextStyle(fontSize: 15, color: Colors.black54),
        children: [
          TextSpan(
            text: title,
            style: Theme.of(context).textTheme.bodyLarge!.copyWith(
              fontSize: 15,
              color: ColorPalette.primaryColor,
            ),
          ),
          TextSpan(
            text: value,
            style: Theme.of(context).textTheme.bodyLarge!.copyWith(
              fontSize: 16,
              color: isChangeColor == true
                  ? Colors.red
                  : ColorPalette.lightSecondaryColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget customButton({required String title, required Function onTap}) {
    return GestureDetector(
      onTap: () => onTap(),
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [
              ColorPalette.lightSecondaryColor,
              ColorPalette.secondaryColor,
              ColorPalette.primaryColor,
            ],
            // light → dark green
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
          borderRadius: BorderRadius.circular(10),
        ),
        child: UniversalText(
          text: title,
          fontSize: 16,
          color: ColorPalette.whiteColor,
        ),
      ),
    );
  }

  Widget cancelCustomButton({required String title, required Function onTap}) {
    return GestureDetector(
      onTap: () => onTap(),
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Colors.deepOrange, Colors.redAccent, Colors.red],
            // light → dark green
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
          borderRadius: BorderRadius.circular(10),
        ),
        child: UniversalText(
          text: title,
          fontSize: 16,
          color: ColorPalette.whiteColor,
        ),
      ),
    );
  }
}
