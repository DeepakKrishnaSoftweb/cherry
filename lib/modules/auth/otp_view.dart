import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

import '../../controllers/auth_controller.dart';
import '../../theme/app_colors.dart';
import '../../utils/constants/app_constant_ui/universal_button.dart';
import '../../utils/constants/app_constant_ui/universal_loader.dart';
import '../../utils/constants/app_constant_ui/universal_text.dart';
import '../../utils/constants/app_constants/app_images.dart';

class OtpView extends StatelessWidget {
  const OtpView({super.key});

  @override
  Widget build(BuildContext context) {
    final args = Get.arguments as Map<String, dynamic>;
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
                            AppImages.otpIllustration,
                            height: size.height * 0.25,
                          ),
                        ),
                        SizedBox(height: size.height * 0.05),
                        const UniversalText(
                          text: 'Verification Code',
                          fontSize: 26,
                          color: ColorPalette.primaryColor,
                        ),
                        UniversalText(
                          text:
                              "Sent an OTP on your registered mobile number \n+91 ${args['mobile']}",
                          fontSize: 16,
                          color: ColorPalette.lightSecondaryColor,
                        ),
                        SizedBox(height: size.height * 0.06),
                        Padding(
                          padding: const EdgeInsets.all(6.0),
                          child: PinCodeTextField(
                            appContext: context,
                            pastedTextStyle: TextStyle(
                              color: Colors.green.shade600,
                              fontWeight: FontWeight.bold,
                            ),
                            length: 6,
                            obscureText: true,
                            obscuringCharacter: '*',
                            obscuringWidget: ClipRRect(
                              borderRadius: BorderRadius.circular(5),
                              child: Image.asset(
                                AppImages.logo,
                                height: 25,
                                width: 25,
                              ),
                            ),
                            blinkWhenObscuring: true,
                            animationType: AnimationType.fade,
                            pinTheme: PinTheme(
                              shape: PinCodeFieldShape.underline,
                              borderRadius: BorderRadius.circular(10),
                              fieldHeight: 50,
                              fieldWidth: 40,
                              inactiveFillColor: ColorPalette.primaryColor
                                  .withOpacity(0.1),
                              inactiveColor: ColorPalette.primaryColor,
                              selectedColor: ColorPalette.primaryColor,
                              selectedFillColor: ColorPalette.primaryColor
                                  .withOpacity(0.1),
                              activeFillColor: Theme.of(
                                context,
                              ).colorScheme.secondary,
                              activeColor: ColorPalette.primaryColor,
                            ),
                            cursorColor: ColorPalette.primaryColor,
                            animationDuration: const Duration(
                              milliseconds: 300,
                            ),
                            enableActiveFill: true,
                            controller: controller.otpController,
                            keyboardType: TextInputType.number,
                            boxShadows: const [
                              BoxShadow(
                                offset: Offset(0, 1),
                                color: Colors.black12,
                                blurRadius: 10,
                              ),
                            ],
                            onCompleted: (v) {
                              debugPrint("Completed");
                              print("OTP : $v");
                            },
                            onChanged: (value) {},
                            autoDisposeControllers: false,
                            beforeTextPaste: (text) {
                              debugPrint("Allowing to paste $text");
                              return true;
                            },
                          ),
                        ),
                        SizedBox(height: size.height * 0.03),
                        UniversalButton(
                          onPressed: controller.verifyOTP,
                          text: "VERIFY",
                        ),
                        SizedBox(height: size.height * 0.02),
                        Obx(
                          () => Center(
                            child: RichText(
                              text: TextSpan(
                                style: TextStyle(
                                  fontSize: 15,
                                  color: Colors.black54,
                                ),
                                children: [
                                  TextSpan(
                                    text: "Haven't received the code ",
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyLarge!
                                        .copyWith(
                                          fontSize: 16,
                                          color: ColorPalette.primaryColor,
                                        ),
                                  ),
                                  TextSpan(
                                    text: controller.resendTime.value,
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyLarge!
                                        .copyWith(
                                          fontSize: 18,
                                          color:
                                              ColorPalette.lightSecondaryColor,
                                          decoration: TextDecoration.underline,
                                        ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: size.height * 0.001),
                        controller.resendTime.value == "00:00"
                            ? Center(
                                child: const UniversalText(
                                  text: "Resend OTP",
                                  fontSize: 16,
                                  color: ColorPalette.primaryColor,
                                ),
                              )
                            : const SizedBox(),
                        SizedBox(height: size.height * 0.04),
                        Center(
                          child: UniversalText(
                            text: "OTP : ${args['otp']}",
                            fontSize: 22,
                            color: ColorPalette.primaryColor,
                          ),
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
