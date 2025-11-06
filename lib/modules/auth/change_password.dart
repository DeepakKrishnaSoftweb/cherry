import 'package:cherry/theme/app_colors.dart';
import 'package:cherry/utils/constants/app_constant_ui/universal_appbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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
      appBar: CustomLeadingAppBar(appBarTitle: "Change MPIN"),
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
                          labelText: 'Old MPIN',
                          hintText: 'Enter your old MPIN',
                          prefixIcon: Icons.password,
                          keyboardType: TextInputType.visiblePassword,
                          obscureRequired: true,
                          obscureText: controller.obscureOldText,
                          onObscureToggle: controller.obscureOldChange,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                            LengthLimitingTextInputFormatter(4),
                          ],
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter a old MPIN';
                            }
                            if (value.length > 5) {
                              return 'MPIN must be exactly 4 digits';
                            }
                            return null; // Return null if the input is valid
                          },
                        ),
                        SizedBox(height: size.height * 0.02),
                        UniversalTextFormField(
                          controller: controller.newPasswordController,
                          labelText: 'New MPIN',
                          hintText: 'Enter your new MPIN',
                          prefixIcon: Icons.password,
                          keyboardType: TextInputType.visiblePassword,
                          obscureRequired: true,
                          obscureText: controller.obscureText,
                          onObscureToggle: controller.obscureChange,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                            LengthLimitingTextInputFormatter(4),
                          ],
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter a new MPIN';
                            }
                            if (value.length > 5) {
                              return 'New MPIN must be exactly 4 digits';
                            }
                            return null; // Return null if the input is valid
                          },
                        ),
                        SizedBox(height: size.height * 0.02),
                        UniversalTextFormField(
                          controller: controller.confirmNewPasswordController,
                          labelText: 'Confirm MPIN',
                          hintText: 'Enter your confirm MPIN',
                          prefixIcon: Icons.password,
                          keyboardType: TextInputType.visiblePassword,
                          obscureRequired: true,
                          obscureText: controller.obscureConfirmText,
                          onObscureToggle: controller.obscureConfirmChange,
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
                if (controller.isLoading.value == true) UiConstants.appLoader(),
              ],
            ),
          );
        },
      ),
    );
  }
}
