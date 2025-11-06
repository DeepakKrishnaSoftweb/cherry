import 'package:cherry/utils/constants/app_constant_ui/universal_color.dart';
import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';

/// A universal, reusable button widget with consistent styling.
///
/// This widget encapsulates an [ElevatedButton] and applies a predefined
/// Material Design style, including rounded corners, a primary color,
/// and a bold text style. It's designed for consistent use across the app.
class UniversalButton extends StatelessWidget {
  /// The text to display on the button.
  final String text;

  /// The callback that is called when the button is tapped.
  final VoidCallback onPressed;

  /// The background color of the button. Defaults to Colors.blueAccent.
  final Color backgroundColor;

  /// The color of the text on the button. Defaults to Colors.white.
  final Color textColor;

  /// The padding around the button's content.
  final EdgeInsetsGeometry padding;

  /// The border radius for the button's corners.
  final BorderRadiusGeometry borderRadius;

  /// The elevation of the button.
  final double elevation;

  /// The font size of the button.
  final double fontSize;

  /// Constructor for UniversalButton.
  const UniversalButton(
      {super.key,
      required this.text,
      required this.onPressed,
      this.backgroundColor = ColorPalette.primaryColor, // Default primary color
      this.textColor = ColorPalette.whiteColor, // Default text color
      this.padding = const EdgeInsets.symmetric(
          horizontal: 30, vertical: 10), // Default padding
      this.borderRadius = const BorderRadius.all(
          Radius.circular(30.0)), // Default rounded corners
      this.elevation = 5, // Default elevation for a subtle shadow
      this.fontSize = 20});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient : AppGradients.universalButtonColor,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.5),
            blurRadius: 9,
            offset: const Offset(2, 4),
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          //foregroundColor: textColor,
          // Use foregroundColor for text color
          padding: padding,
          shape: RoundedRectangleBorder(
            borderRadius: borderRadius,
          ),
          elevation: elevation,
          textStyle: Theme.of(context)
              .textTheme
              .bodyLarge!
              .copyWith(fontSize: 20, color: ColorPalette.whiteColor),
        ),
        child: Text(text),
      ),
    );
  }
}

class UniversalIconButton extends StatelessWidget {
  /// The text to display on the button.
  final String text;

  /// The callback that is called when the button is tapped.
  final VoidCallback onPressed;

  /// The background color of the button. Defaults to Colors.blueAccent.
  final Color backgroundColor;

  /// The color of the text on the button. Defaults to Colors.white.
  final Color textColor;

  /// The padding around the button's content.
  final EdgeInsetsGeometry padding;

  /// The border radius for the button's corners.
  final BorderRadiusGeometry borderRadius;

  /// The elevation of the button.
  final double elevation;

  /// The font size of the button.
  final double fontSize;

  final IconData icon;

  /// Constructor for UniversalButton.
  const UniversalIconButton(
      {super.key,
        required this.text,
        required this.icon,
        required this.onPressed,
        this.backgroundColor = ColorPalette.primaryColor, // Default primary color
        this.textColor = ColorPalette.whiteColor, // Default text color
        this.padding = const EdgeInsets.symmetric(
            horizontal: 30, vertical: 10), // Default padding
        this.borderRadius = const BorderRadius.all(
            Radius.circular(30.0)), // Default rounded corners
        this.elevation = 5, // Default elevation for a subtle shadow
        this.fontSize = 20});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient : AppGradients.universalButtonColor,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.5),
            blurRadius: 9,
            offset: const Offset(2, 4),
          ),
        ],
      ),
      child: ElevatedButton.icon(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          padding: padding,
          shape: RoundedRectangleBorder(
            borderRadius: borderRadius,
          ),
          elevation: elevation,
          textStyle: Theme.of(context)
              .textTheme
              .bodyLarge!
              .copyWith(fontSize: fontSize, color: ColorPalette.whiteColor),
        ),
        icon: Icon(icon, color: ColorPalette.whiteColor,size: 25,),
        label: Text(text),
      ),
    );
  }
}
