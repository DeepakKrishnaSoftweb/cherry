import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';

/// A universal, reusable Text widget with consistent default styling.
///
/// This widget encapsulates a [Text] widget and applies a predefined
/// default text style, allowing for easy customization of common properties
/// like font size, weight, color, alignment, and overflow behavior.
class UniversalText extends StatelessWidget {
  /// The text to display.
  final String text;

  /// The style to use for the text.
  /// If null, a default style will be applied.
  final TextStyle? style;

  /// How the text should be aligned horizontally.
  final TextAlign? textAlign;

  /// The maximum number of lines for the text to span.
  final int? maxLines;

  /// How visual overflow should be handled.
  final TextOverflow? overflow;

  /// Whether the text should break at soft line breaks.
  final bool? softWrap;

  /// The color of the text. Overrides style.color if provided.
  final Color? color;

  /// The font size of the text. Overrides style.fontSize if provided.
  final double? fontSize;

  /// The font weight of the text. Overrides style.fontWeight if provided.
  final FontWeight? fontWeight;

  /// Constructor for UniversalText.
  const UniversalText({
    super.key,
    required this.text,
    this.style,
    this.textAlign,
    this.maxLines,
    this.overflow,
    this.softWrap,
    this.color,
    this.fontSize,
    this.fontWeight,
  });

  @override
  Widget build(BuildContext context) {
    // Define a default text style for the app

    final TextStyle defaultTextStyle = Theme.of(context)
        .textTheme
        .bodyLarge!
        .copyWith(fontSize: 18, color: ColorPalette.secondaryColor);

    // Merge the default style with the provided style and individual properties
    final TextStyle effectiveStyle = defaultTextStyle.merge(style).copyWith(
          color: color,
          fontSize: fontSize,
          fontWeight: fontWeight,
        );

    return Text(
      text,
      style: effectiveStyle,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
      softWrap: softWrap,
    );
  }
}
