import 'package:cherry/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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
                              text: 'Create New Security MPIN',
                              fontSize: 26,
                              color: ColorPalette.primaryColor,
                            ),
                            const UniversalText(
                              text: "Please enter your new 4 digit MPIN",
                              fontSize: 16,
                              color: ColorPalette.lightSecondaryColor,
                            ),
                            SizedBox(height: size.height * 0.03),
                            UniversalTextFormField(
                              controller: controller.setPasswordController,
                              labelText: 'MPIN',
                              hintText: '4 digit security MPIN',
                              prefixIcon: Icons.password,
                              keyboardType: TextInputType.visiblePassword,
                              obscureRequired: true,
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                                LengthLimitingTextInputFormatter(4),
                              ],
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter a MPIN';
                                }
                                if (value.length > 5) {
                                  return 'MPIN must be exactly 4 digits';
                                }
                                return null; // Return null if the input is valid
                              },
                              obscureText: controller.obscureText,
                              onObscureToggle: controller.obscureChange,
                            ),
                            SizedBox(height: size.height * 0.02),
                            UniversalTextFormField(
                              controller: controller.confirmPasswordController,
                              labelText: 'Confirm MPIN',
                              hintText: 'Confirm 4 digits security MPIN',
                              prefixIcon: Icons.password,
                              keyboardType: TextInputType.visiblePassword,
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                                LengthLimitingTextInputFormatter(4),
                              ],
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter a confirm MPIN';
                                }
                                if (value.length > 5) {
                                  return 'Confirm MPIN must be exactly 4 digits';
                                }
                                return null; // Return null if the input is valid
                              },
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