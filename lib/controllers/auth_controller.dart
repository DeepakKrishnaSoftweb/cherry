import 'dart:async';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:multiple_result/multiple_result.dart';

import '../models/message_model.dart';
import '../models/user_model.dart';
import '../routes/app_routes.dart';
import '../services/api_service.dart';
import '../utils/constants/app_constant_ui/universal_loader.dart';
import '../utils/constants/app_constants/app_strings.dart';

class AuthController extends GetxController {
  // SignIn controllers
  final userPhoneController = TextEditingController();
  final userPasswordController = TextEditingController();

  // OTP controllers
  final otpController = TextEditingController();

  // Create password controllers
  final setPasswordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  // Change password controllers
  final oldPasswordController = TextEditingController();
  final newPasswordController = TextEditingController();
  final confirmNewPasswordController = TextEditingController();

  // Account update controllers
  final emailController = TextEditingController();
  final nameController = TextEditingController();

  final formKey = GlobalKey<FormState>();
  bool obscureText = false;
  bool obscureConfirmText = false;
  bool obscureOldText = false;
  RxBool isLoading = false.obs;
  int start = 60;
  late Timer _timer;
  RxString resendTime = '00:60'.obs;
  RxString otp = ''.obs;
  RxBool isVerify = false.obs;

  /// Request OTP
  Future<void> requestOTP() async {
    isLoading.value = true;
    update();
    final Map<String, dynamic> payload = {"mobile": userPhoneController.text};

    log('Payload : $payload');
    final Result<Map<String, dynamic>, MessageModel> data =
        await ApiClient.requestOTP(payload);
    data.when(
      (data) {
        isVerify.value = data["is_verified"] ?? false;
        log("OTP : ${data["otp"]}");
        isLoading.value = false;
        update();
        if (isVerify.value == false) {
          Get.toNamed(
            AppRoutes.verifyOTP,
            arguments: {"mobile": userPhoneController.text,"otp": data["otp"]},
          );
          startTimer();
        }
      },
      (error) {
        UiConstants.errorSnackBar(
          title: 'Error!',
          message: error.message.toString(),
        );
        isLoading.value = false;
        update();
      },
    );
  }

  /// Verify OTP
  Future<void> verifyOTP() async {
    isLoading.value = true;
    update();
    final Map<String, dynamic> payload = {"otp": otpController.text};

    log('Payload : $payload');
    final Result<Map<String, dynamic>, MessageModel> data =
        await ApiClient.verifyOTP(payload);
    data.when(
      (data) {
        isLoading.value = false;
        update();
        Get.toNamed(
          AppRoutes.createPassword,
          arguments: {"mobile": userPhoneController.text},
        );
      },
      (error) {
        UiConstants.errorSnackBar(
          title: 'Error!',
          message: error.message.toString(),
        );
        isLoading.value = false;
        update();
      },
    );
  }

  /// Change Password
  Future<void> changePassword() async {
    isLoading.value = true;
    update();
    final Map<String, dynamic> payload;

    payload = {
      "mobile": userPhoneController.text,
      "password": setPasswordController.text,
      "confirm_password": confirmPasswordController.text,
    };

    log('Payload : $payload');
    final Result<UserData, MessageModel> data = await ApiClient.setPassword(
      payload,
    );
    data.when(
      (data) {
        isLoading.value = false;
        update();
        UiConstants.snackBar(
          title: 'Success!',
          message: "Password change successfully",
        );
        Get.back();
      },
      (error) {
        UiConstants.errorSnackBar(
          title: 'Error!',
          message: error.message.toString(),
        );
        isLoading.value = false;
        update();
      },
    );
  }

  /// Set Password
  Future<void> setPassword() async {
    isLoading.value = true;
    update();
    final Map<String, dynamic> payload;

    if (isVerify.value == true) {
      payload = {
        "mobile": userPhoneController.text,
        "password": userPasswordController.text,
        "confirm_password": userPasswordController.text,
      };
    } else {
      payload = {
        "mobile": userPhoneController.text,
        "password": setPasswordController.text,
        "confirm_password": confirmPasswordController.text,
      };
    }

    log('Payload : $payload');
    final Result<UserData, MessageModel> data = await ApiClient.setPassword(
      payload,
    );
    data.when(
      (data) {
        storage.setToken(data.token!);
        storage.userName(data.data!.name!);
        storage.userNumber(data.data!.mobile!);
        storage.userEmail(data.data!.email!);
        storage.userRole(data.data!.role!);

        log("Role : ${data.data!.role}");
        isLoading.value = false;
        update();

        if (data.data!.role == "broker") {
          Get.offNamedUntil(AppRoutes.parties, (route) => false);
        } else {
          Get.offNamedUntil(AppRoutes.home, (route) => false);
        }
      },
      (error) {
        UiConstants.errorSnackBar(
          title: 'Error!',
          message: error.message.toString(),
        );
        isLoading.value = false;
        update();
      },
    );
  }

  /// Profile Update
  Future<void> accountUpdate() async {
    isLoading.value = true;
    update();
    final Map<String, dynamic> payload;

    payload = {
      "mobile": userPhoneController.text,
      "password": setPasswordController.text,
      "confirm_password": confirmPasswordController.text,
    };

    log('Payload : $payload');
    final Result<UserData, MessageModel> data = await ApiClient.setPassword(
      payload,
    );
    data.when(
      (data) {
        isLoading.value = false;
        update();
        UiConstants.snackBar(
          title: 'Success!',
          message: "Account update successfully",
        );
        Get.back();
      },
      (error) {
        UiConstants.errorSnackBar(
          title: 'Error!',
          message: error.message.toString(),
        );
        isLoading.value = false;
        update();
      },
    );
  }

  /// Verified or not
  isVerifyChange() {
    isVerify.value = !isVerify.value;
    update();
  }

  /// Password visible or not visible
  obscureChange() {
    obscureText = !obscureText;
    update();
  }

  /// Confirm Password visible or not visible
  obscureConfirmChange() {
    obscureConfirmText = !obscureConfirmText;
    update();
  }

  /// Old Password visible or not visible
  obscureOldChange() {
    obscureOldText = !obscureOldText;
    update();
  }

  /// Otp Timer Formatting
  String formatTime(int seconds) {
    final int minutes = seconds ~/ 60;
    final int remainingSeconds = seconds % 60;
    final String minutesStr = minutes.toString().padLeft(2, '0');
    final String secondsStr = remainingSeconds.toString().padLeft(2, '0');
    resendTime.value = '$minutesStr:$secondsStr';
    return resendTime.value;
  }

  /// Otp Timer
  void startTimer() {
    const oneSec = Duration(seconds: 1);
    _timer = Timer.periodic(oneSec, (Timer timer) {
      if (start == 00) {
        start = 00;
        timer.cancel();
        formatTime(start);
        update();
      } else {
        start--;
        formatTime(start);
        update();
      }
    });
  }

  /// OTP Validation
  bool otpValidate() {
    if (otpController.text.length != 6) {
      UiConstants.errorSnackBar(
        title: 'Alert!',
        message: 'Please enter valid OTP',
      );
      return false;
    }
    return true;
  }
}
