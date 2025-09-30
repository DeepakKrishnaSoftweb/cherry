import 'package:cherry/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/auth_controller.dart';
import '../../utils/constants/app_constant_ui/universal_button.dart';
import '../../utils/constants/app_constant_ui/universal_loader.dart';
import '../../utils/constants/app_constant_ui/universal_text.dart';
import '../../utils/constants/app_constant_ui/universal_textfield.dart';
import '../../utils/constants/app_constants/app_images.dart';

class CreatePasswordView extends StatelessWidget {
  const CreatePasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
        backgroundColor: ColorPalette.greenish,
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
                            SizedBox(height: size.height * 0.05),
                            Center(
                              child: Image.asset(
                                AppImages.loginIllustration,
                                height: size.height * 0.25,
                              ),
                            ),
                            SizedBox(height: size.height * 0.05),
                            const UniversalText(
                              text: 'Create Password',
                              fontSize: 26,
                              color: ColorPalette.primaryColor,
                            ),
                            const UniversalText(
                              text: "Instantly create strong and secure passwords to keep your account safe",
                              fontSize: 16,
                              color: ColorPalette.lightSecondaryColor,
                            ),
                            SizedBox(height: size.height * 0.06),
                            UniversalTextFormField(
                              controller: controller.setPasswordController,
                              labelText: 'Password',
                              hintText: 'Enter your Password',
                              prefixIcon: Icons.password,
                              keyboardType: TextInputType.visiblePassword,
                              obscureRequired: true,
                              obscureText: controller.obscureText,
                              onObscureToggle: controller.obscureChange,
                            ),
                            SizedBox(height: size.height * 0.02),
                            UniversalTextFormField(
                              controller: controller.confirmPasswordController,
                              labelText: 'Confirm Password',
                              hintText: 'Enter your confirm Password',
                              prefixIcon: Icons.password,
                              keyboardType: TextInputType.visiblePassword,
                              obscureRequired: true,
                              obscureText: controller.obscureConfirmText,
                              onObscureToggle: controller.obscureConfirmChange,
                            ),
                            SizedBox(height: size.height * 0.04),
                            UniversalButton(
                              onPressed: controller.setPassword,
                              text: "SUBMIT",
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