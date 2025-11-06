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

class SignInView extends StatelessWidget {
  const SignInView({super.key});

  @override
  Widget build(BuildContext context) {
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
                    child: Form(
                      key: controller.formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: Get.height * 0.05),
                          Center(
                            child: Image.asset(
                              AppImages.loginIllustration,
                              height: Get.height * 0.25,
                            ),
                          ),
                          SizedBox(height: Get.height * 0.05),
                          const UniversalText(
                            text: 'Get Started',
                            fontSize: 26,
                            color: ColorPalette.primaryColor,
                          ),
                          const UniversalText(
                            text: "Let's login to continue exploring",
                            fontSize: 16,
                            color: ColorPalette.lightSecondaryColor,
                          ),
                          SizedBox(height: Get.height * 0.06),
                          UniversalTextFormField(
                            controller: controller.userPhoneController,
                            labelText: 'Phone Number',
                            hintText: 'Enter your phone number',
                            prefixIcon: Icons.phone,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                              LengthLimitingTextInputFormatter(10),
                            ],
                            keyboardType: TextInputType.phone,
                            onChanged: (value){
                              if(controller.isVerify.value == true){
                                controller.isVerifyChange();
                              }
                            },
                          ),
                          controller.isVerify.value ?
                          Column(
                            children: [
                              SizedBox(height: Get.height * 0.02),
                              UniversalTextFormField(
                                controller: controller.userPasswordController,
                                labelText: 'MPIN',
                                hintText: 'Enter your MPIN',
                                prefixIcon: Icons.password,
                                inputFormatters: [
                                  FilteringTextInputFormatter.digitsOnly,
                                  LengthLimitingTextInputFormatter(4),
                                ],
                                keyboardType: TextInputType.visiblePassword,
                                obscureRequired: true,
                                obscureText: controller.obscureText,
                                onObscureToggle: controller.obscureChange,
                              ),
                            ],
                          ) : const SizedBox(),
                          SizedBox(height: Get.height * 0.04),
                          UniversalButton(
                            onPressed: (){
                              if(controller.isVerify.value == true){
                                controller.setPassword();
                              }else{
                                controller.requestOTP();
                              }
                            },
                            // onPressed: () {
                            //   // controller.startTimer();
                            //   if(controller.isVerify.value == false){
                            //     controller.isVerifyChange();
                            //   }else{
                            //     Get.to(OtpView());
                            //   }
                            // },
                            text: "SUBMIT",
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
