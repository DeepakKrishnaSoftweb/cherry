import 'dart:io';

import 'package:cherry/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/auth_controller.dart';
import '../../utils/api/api_base_path.dart';
import '../../utils/constants/app_constant_ui/universal_appbar.dart';
import '../../utils/constants/app_constant_ui/universal_button.dart';
import '../../utils/constants/app_constant_ui/universal_loader.dart';
import '../../utils/constants/app_constant_ui/universal_text.dart';
import '../../utils/constants/app_constant_ui/universal_textfield.dart';
import '../../utils/constants/app_constants/app_strings.dart';

class AccountUpdateView extends StatelessWidget {
  const AccountUpdateView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorPalette.greenish,
      appBar: CustomLeadingAppBar(appBarTitle: "Account Update"),
      body: GetBuilder<AuthController>(
        init: AuthController(),
        builder: (controller) {
          return SafeArea(
            child: Stack(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: SingleChildScrollView(
                    child: Form(
                      key: controller.formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Center(
                          //   child: Stack(
                          //     clipBehavior: Clip.none,
                          //     children: [
                          //       GestureDetector(
                          //         onTap: () {
                          //           controller.showPicker(context);
                          //         },
                          //         child: Container(
                          //           width: 90,
                          //           height: 90,
                          //           decoration: BoxDecoration(
                          //             shape: BoxShape.circle,
                          //             border: Border.all(
                          //               color: ColorPalette.lightSecondaryColor,
                          //               width: 3,
                          //             ),
                          //           ),
                          //           child: ClipOval(
                          //             child: controller.imageFilePath.value != null
                          //                 ? Image.file(
                          //                     File(
                          //                       controller.imageFilePath.value.toString(),
                          //                     ),
                          //                     fit: BoxFit.fill,
                          //                   )
                          //                 : box.read('userImage') != null
                          //                 ? Image.network(
                          //                     BaseUrl.imageBaseUrl(
                          //                       box.read('userImage'),
                          //                     ),
                          //                     fit: BoxFit.fill,
                          //                   )
                          //                 : Center(
                          //                     child: UniversalText(
                          //                       text: box.read('userName')[0],
                          //                       fontSize: 40,
                          //                       color:
                          //                           ColorPalette.primaryColor,
                          //                     ),
                          //                   ),
                          //           ),
                          //         ),
                          //       ),
                          //       Positioned(
                          //         right: -5,
                          //         bottom: 7,
                          //         child: Icon(
                          //           Icons.camera_alt,
                          //           size: 30,
                          //           color: ColorPalette.primaryColor,
                          //         ),
                          //       ),
                          //     ],
                          //   ),
                          // ),
                          // SizedBox(height: Get.height * 0.03),
                          UniversalTextFormField(
                            controller: controller.nameController,
                            labelText: 'Name',
                            hintText: 'Enter your name',
                            prefixIcon: Icons.person,
                            keyboardType: TextInputType.name,
                          ),
                          SizedBox(height: Get.height * 0.02),
                          UniversalTextFormField(
                            controller: controller.emailController,
                            labelText: 'Email Address',
                            hintText: 'Enter your email address',
                            prefixIcon: Icons.email,
                            keyboardType: TextInputType.emailAddress,
                          ),
                          SizedBox(height: Get.height * 0.04),
                          UniversalButton(
                            onPressed: controller.accountUpdate,
                            text: "UPDATE",
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                if (controller.isLoading.value == true) UiConstants.appLoader(),
              ],
            ),
          );
        },
      ),
    );
  }
}
