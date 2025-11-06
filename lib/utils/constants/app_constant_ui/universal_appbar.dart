import 'package:cherry/utils/constants/app_constant_ui/universal_color.dart';
import 'package:cherry/utils/constants/app_constant_ui/universal_text.dart';
import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String appBarTitle;
  final Widget actionWidget1;
  final Widget leading;

  const CustomAppBar({
    super.key,
    required this.appBarTitle,
    this.actionWidget1 = const Text(''),
    this.leading = const Text(''),
  });

  @override
  Size get preferredSize => const Size.fromHeight(56);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      elevation: 5,
      title: UniversalText(
        text: appBarTitle,
        fontSize: 22,
        color: ColorPalette.whiteColor,
      ),
      leading: leading,
      actions: [
        actionWidget1,
      ],
      flexibleSpace: Container(
        decoration: const BoxDecoration(
          gradient : AppGradients.universalColor,
        ),
      ),
    );
  }
}

class CustomLeadingAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  final String appBarTitle;
  final Widget actionWidget1;

  const CustomLeadingAppBar({
    super.key,
    required this.appBarTitle,
    this.actionWidget1 = const Text(''),
  });

  @override
  Size get preferredSize => const Size.fromHeight(56);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      elevation: 5,
      automaticallyImplyLeading: true,
      title: UniversalText(
        text: appBarTitle,
        fontSize: 22,
        color: ColorPalette.whiteColor,
      ),
      actions: [
        actionWidget1,
      ],
      flexibleSpace: Container(
        decoration: const BoxDecoration(
          gradient : AppGradients.universalColor,
        ),
      ),
    );
  }
}

class CustomChatLeadingAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  final String appBarTitle;
  final String dateTime;
  final Widget actionWidget1;

  const CustomChatLeadingAppBar({
    super.key,
    required this.appBarTitle,
    required this.dateTime,
    this.actionWidget1 = const Text(''),
  });

  @override
  Size get preferredSize => const Size.fromHeight(56);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      elevation: 5,
      automaticallyImplyLeading: true,
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          UniversalText(
            text: appBarTitle,
            fontSize: 18,
            color: ColorPalette.whiteColor,
          ),
          UniversalText(
            text: dateTime,
            fontSize: 14,
            color: ColorPalette.whiteColor,
          ),
        ],
      ),
      actions: [
        actionWidget1,
      ],
      flexibleSpace: Container(
        decoration: const BoxDecoration(
          gradient : AppGradients.universalColor,
        ),
      ),
    );
  }
}