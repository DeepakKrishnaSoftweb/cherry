import 'package:cherry/theme/app_colors.dart';
import 'package:cherry/utils/constants/app_constant_ui/universal_appbar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/auth_controller.dart';
import '../../utils/constants/app_constant_ui/universal_button.dart';
import '../../utils/constants/app_constant_ui/universal_loader.dart';
import '../../utils/constants/app_constant_ui/universal_text.dart';
import '../../utils/constants/app_constant_ui/universal_textfield.dart';
import '../../utils/constants/app_constants/app_images.dart';

class ChangePasswordView extends StatelessWidget {
  const ChangePasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
        backgroundColor: ColorPalette.greenish,
        appBar: CustomLeadingAppBar(appBarTitle: "Change Password"),
        body: GetBuilder<AuthController>(
            init: AuthController(),
            builder: (controller) {
              return SafeArea(
                child: Stack(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            UniversalTextFormField(
                              controller: controller.oldPasswordController,
                              labelText: 'Old Password',
                              hintText: 'Enter your old password',
                              prefixIcon: Icons.password,
                              keyboardType: TextInputType.visiblePassword,
                              obscureRequired: true,
                              obscureText: controller.obscureOldText,
                              onObscureToggle: controller.obscureOldChange,
                            ),
                            SizedBox(height: size.height * 0.02),
                            UniversalTextFormField(
                              controller: controller.newPasswordController,
                              labelText: 'New Password',
                              hintText: 'Enter your new password',
                              prefixIcon: Icons.password,
                              keyboardType: TextInputType.visiblePassword,
                              obscureRequired: true,
                              obscureText: controller.obscureText,
                              onObscureToggle: controller.obscureChange,
                            ),
                            SizedBox(height: size.height * 0.02),
                            UniversalTextFormField(
                              controller: controller.confirmNewPasswordController,
                              labelText: 'Confirm Password',
                              hintText: 'Enter your confirm password',
                              prefixIcon: Icons.password,
                              keyboardType: TextInputType.visiblePassword,
                              obscureRequired: true,
                              obscureText: controller.obscureConfirmText,
                              onObscureToggle: controller.obscureConfirmChange,
                            ),
                            SizedBox(height: size.height * 0.04),
                            UniversalButton(
                              onPressed: controller.changePassword,
                              text: "CHANGE PASSWORD",
                            ),
                          ],
                        ),
                      ),
                    ),
                    if (controller.isLoading.value == true) UiConstants.appLoader()
                  ],
                ),
              );
            }));
  }
}