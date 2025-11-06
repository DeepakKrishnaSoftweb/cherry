import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';

class AppGradients {
  static const LinearGradient universalColor = LinearGradient(
    begin: Alignment.centerRight,
    end: Alignment.centerLeft,
    colors: <Color>[
      ColorPalette.lightSecondaryColor,
      ColorPalette.secondaryColor,
      ColorPalette.primaryColor,
    ],
  );

  static const LinearGradient universalButtonColor = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: <Color>[
      ColorPalette.lightSecondaryColor,
      ColorPalette.secondaryColor,
      ColorPalette.primaryColor,
    ],
  );
}