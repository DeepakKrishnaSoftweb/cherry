import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../theme/app_colors.dart';

/// A universal, reusable TextFormField with consistent styling and common validation.
///
/// This widget encapsulates a [TextFormField] and applies a predefined Material Design
/// style, including rounded borders, blue accent colors, and optional icon.
/// It also includes common validation patterns.
class UniversalTextFormField extends StatelessWidget {
  /// A unique key for the form field, useful for form validation.
  final Key? fieldKey;

  /// The controller for the text being edited.
  final TextEditingController? controller;

  /// The text that describes the input field.
  final String? labelText;

  /// Text that appears in the input field when it's empty.
  final String? hintText;

  /// The icon to display before the input field.
  final IconData? prefixIcon;

  /// The icon to display after the input field.
  final IconData? suffixIcon;

  /// Whether the text is obscured (e.g., for passwords).
  final bool obscureText;

  /// Whether the text is obscured required check
  final bool obscureRequired;

  /// Callback when the obscure text icon is pressed (e.g., for password visibility toggle).
  final VoidCallback? onObscureToggle;

  /// Callback when the suffix icon is pressed
  final VoidCallback? onSuffixToggle;

  /// Added onChanged property
  final ValueChanged<String>? onChanged;

  /// The type of keyboard to use for editing the text.
  final TextInputType keyboardType;

  final EdgeInsetsGeometry? contentPadding;

  final List<TextInputFormatter>? inputFormatters;

  /// The maximum number of lines for the text field to grow.
  /// If null, it defaults to 1. Set to null for unlimited lines.
  final int? maxLines;

  /// The minimum number of lines for the text field.
  /// Defaults to 1.
  final int? minLines;

  /// A function that validates the input.
  /// Returns an error string if the input is invalid, or null if valid.
  final String? Function(String?)? validator;

  /// Constructor for UniversalTextFormField.
  /// All parameters are final to allow the widget to be const.
  const UniversalTextFormField(
      {this.fieldKey,
      this.controller,
      this.labelText,
      this.hintText,
        this.contentPadding,
      this.prefixIcon,
      this.suffixIcon,
      this.obscureText = false,
      this.obscureRequired = false, // Default to not obscure text
      this.onObscureToggle,
      this.onSuffixToggle,
      this.keyboardType = TextInputType.text,
      this.maxLines = 1, // Default to single line
      this.minLines = 1, // Default to single line
      this.validator,
      this.onChanged,this.inputFormatters})
      : super(key: fieldKey); // Use fieldKey as the widget's key

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      maxLines: maxLines,
      minLines: minLines,
      validator: validator,
      cursorColor: ColorPalette.primaryColor,
      onChanged: onChanged,
      style: Theme.of(context)
          .textTheme
          .bodyLarge!
          .copyWith(color: ColorPalette.primaryColor),
      inputFormatters :inputFormatters,
      decoration: InputDecoration(
        labelText: labelText,
        hintText: hintText,
        contentPadding: contentPadding,
        labelStyle: Theme.of(context)
            .textTheme
            .bodyLarge!
            .copyWith(color: ColorPalette.secondaryColor),
        hintStyle: Theme.of(context)
            .textTheme
            .bodyLarge!
            .copyWith(color: ColorPalette.secondaryColor),
        prefixIcon: prefixIcon != null
            ? Icon(prefixIcon, color: ColorPalette.secondaryColor)
            : null,
        suffixIcon:
            obscureRequired // Only show suffix icon if obscureText is true
                ? IconButton(
                    icon: Icon(
                      obscureText ? Icons.visibility_off : Icons.visibility,
                      color: ColorPalette.secondaryColor,
                    ),
                    onPressed: onObscureToggle,
                  )
                : suffixIcon != null
                    ? IconButton(
                        icon: Icon(
                          suffixIcon,
                          color: ColorPalette.secondaryColor,
                        ),
                        onPressed: onSuffixToggle,
                      )
                    : null,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.0),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.0),
          borderSide:
              const BorderSide(color: ColorPalette.primaryColor, width: 1.0),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.0),
          borderSide:
              const BorderSide(color: ColorPalette.primaryColor, width: 2.0),
        ),

        // Example of custom contentPadding for consistent height, if desired
        // contentPadding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 12.0),
        isDense: true, // Makes the field slightly more compact
      ),
    );
  }
}
