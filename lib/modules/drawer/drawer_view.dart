import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:cherry/utils/constants/app_constants/app_images.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../routes/app_routes.dart';
import '../../theme/app_colors.dart';
import '../../utils/constants/app_constant_ui/universal_text.dart';
import '../../utils/constants/app_constants/app_strings.dart';
import '../cart/cart_view.dart';
import '../products/product_view.dart';

class DrawerScreen extends StatefulWidget {
  const DrawerScreen({super.key});

  @override
  State<DrawerScreen> createState() => _DrawerScreenState();
}

class _DrawerScreenState extends State<DrawerScreen> {
  @override
  Widget build(BuildContext context) {
    List navBarItems = [];

    if (box.read("userRole") == "party") {
      navBarItems = [
        {
          "title": "Account Update",
          "icon": AppImages.accountUpdate,
          "route": () {
            Get.back();
            Get.toNamed(AppRoutes.accountUpdate);
          },
        },
        {
          "title": "Change Password",
          "icon": AppImages.changePassword,
          "route": () {
            Get.back();
            Get.toNamed(AppRoutes.changePassword);
          },
        },
        {
          "title": "Categories",
          "icon": AppImages.products,
          "route": () {
            Get.back();
            Get.toNamed(AppRoutes.categories);
          },
        },
        // {
        //   "title": "Products",
        //   "icon": AppImages.products,
        //   "route": () {
        //     Get.back();
        //     Get.toNamed(AppRoutes.products);
        //   },
        // },
        {
          "title": "Cart",
          "icon": AppImages.cart,
          "route": () {
            Get.back();
            Get.toNamed(AppRoutes.cart);
          },
        },

        {
          "title": "Orders",
          "icon": AppImages.orders,
          "route": () {
            Get.back();
            Get.toNamed(AppRoutes.orders);
          },
        },
        {
          "title": "Address",
          "icon": AppImages.address,
          "route": () {
            Get.back();
            Get.toNamed(AppRoutes.addresses);
          },
        },
        {
          "title": "Logout",
          "icon": AppImages.logout,
          "route": () {
            _logout();
          },
        },
      ];
    } else {
      navBarItems = [
        {
          "title": "Account Update",
          "icon": AppImages.accountUpdate,
          "route": () {
            Get.back();
            Get.toNamed(AppRoutes.accountUpdate);
          },
        },
        {
          "title": "Change Password",
          "icon": AppImages.changePassword,
          "route": () {
            Get.back();
            Get.toNamed(AppRoutes.changePassword);
          },
        },
        {
          "title": "Logout",
          "icon": AppImages.logout,
          "route": () {
            _logout();
          },
        },
      ];
    }

    return Drawer(
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.centerRight,
            end: Alignment.centerLeft,
            colors: <Color>[
              ColorPalette.lightSecondaryColor,
              // ColorPalette.secondaryColor,
              ColorPalette.primaryColor,
            ],
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: Get.height * 0.03),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Center(
                child: UniversalText(
                  text: "Hey, ${box.read('userName')}",
                  fontSize: 22,
                  color: ColorPalette.whiteColor,
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 30),
              child: Divider(color: ColorPalette.whiteColor, thickness: 2),
            ),
            Expanded(
              child: ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: navBarItems.length,
                itemBuilder: (context, index) {
                  return navBarItem(
                    context,
                    navBarItems[index]['route'],
                    navBarItems[index]['icon'],
                    navBarItems[index]['title'],
                  );
                },
              ),
            ),
            //const Spacer(),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 50),
              child: Divider(color: ColorPalette.whiteColor),
            ),
            Center(
              child: UniversalText(
                text: "v1.0.1",
                fontSize: 14,
                color: ColorPalette.whiteColor,
              ),
            ),
            SizedBox(height: Get.height * 0.03),
          ],
        ),
      ),
    );
  }

  Future<dynamic> _logout() {
    return AwesomeDialog(
      context: context,
      dialogType: DialogType.question,
      animType: AnimType.bottomSlide,
      headerAnimationLoop: true,
      title: 'Logout',
      desc: "Are you sure to want to logout?",
      btnOkText: "Logout",
      titleTextStyle: Theme.of(context).textTheme.bodyMedium!.copyWith(
        color: Theme.of(context).colorScheme.primaryContainer,
        fontSize: 20,
      ),
      buttonsTextStyle: Theme.of(context).textTheme.bodyMedium!.copyWith(
        color: Theme.of(context).colorScheme.primary,
        fontSize: 16,
      ),
      descTextStyle: Theme.of(context).textTheme.bodyMedium!.copyWith(
        color: Theme.of(context).colorScheme.primaryContainer,
        fontSize: 16,
      ),
      btnOkColor: ColorPalette.secondaryColor,
      btnOkOnPress: () {
        box.erase();
        Get.offNamedUntil(AppRoutes.signIn, (route) => false);
      },
      btnCancelOnPress: () {
        Get.back();
      },
    ).show();
  }

  // Widget navBarItem(context, Function route, IconData icon, String navTitle) {
  //   return InkWell(
  //     onTap: () {
  //       route();
  //     },
  //     borderRadius: BorderRadius.circular(6),
  //     child: Padding(
  //       padding: const EdgeInsets.symmetric(horizontal: 10),
  //       child: GestureDetector(
  //         onTap: () {
  //           route();
  //         },
  //         child: ListTile(
  //           minLeadingWidth: 10,
  //           minVerticalPadding: 0,
  //           minTileHeight: MediaQuery.of(context).size.height * 0.06,
  //           leading: Icon(icon, color: ColorPalette.whiteColor, size: 25),
  //           title: UniversalText(
  //             text: navTitle,
  //             fontSize: 16,
  //             overflow: TextOverflow.ellipsis,
  //             color: ColorPalette.whiteColor,
  //           ),
  //         ),
  //       ),
  //     ),
  //   );
  // }

  Widget navBarItem(context, Function route, String icon, String navTitle) {
    return InkWell(
      onTap: () {
        route();
      },
      borderRadius: BorderRadius.circular(6),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: GestureDetector(
          onTap: () {
            route();
          },
          child: ListTile(
            minLeadingWidth: 10,
            minVerticalPadding: 0,
            minTileHeight: MediaQuery.of(context).size.height * 0.06,
            leading: Image.asset(
              icon,
              height: Get.height * 0.05,
              width: Get.width * 0.05,
              color: ColorPalette.whiteColor,
            ),
            title: UniversalText(
              text: navTitle,
              fontSize: 16,
              overflow: TextOverflow.ellipsis,
              color: ColorPalette.whiteColor,
            ),
          ),
        ),
      ),
    );
  }
}
