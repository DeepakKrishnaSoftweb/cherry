import 'package:cherry/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/auth_controller.dart';
import '../../utils/constants/app_constant_ui/universal_appbar.dart';
import '../../utils/constants/app_constant_ui/universal_button.dart';
import '../../utils/constants/app_constant_ui/universal_loader.dart';
import '../../utils/constants/app_constant_ui/universal_textfield.dart';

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
                          UniversalTextFormField(
                            controller: controller.emailController,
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
                            onPressed: controller.setPassword,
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