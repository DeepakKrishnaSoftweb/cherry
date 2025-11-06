import 'dart:async';
import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:multiple_result/multiple_result.dart';

import '../models/message_model.dart';
import '../models/profile_model.dart';
import '../models/user_model.dart';
import '../routes/app_routes.dart';
import '../services/api_service.dart';
import '../services/notification_service.dart';
import '../utils/constants/app_constant_ui/universal_loader.dart';
import '../utils/constants/app_constant_ui/universal_text.dart';
import '../utils/constants/app_constants/app_strings.dart';
import '../utils/storage/app_storage.dart';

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
  var imageFilePath = RxnString();

  @override
  void onInit() {
    super.onInit();
    if (box.read('userName') != null) {
      nameController.text = box.read('userName');
    }
    if (box.read('userEmail') != null) {
      emailController.text = box.read('userEmail');
    }
  }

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
            arguments: {"mobile": userPhoneController.text, "otp": data["otp"]},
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
      "old_password": oldPasswordController.text,
      "new_password": newPasswordController.text,
      "confirm_password": confirmNewPasswordController.text,
    };

    log('Payload : $payload');
    final Result<bool, MessageModel> data = await ApiClient.changePassword(
      payload,
    );
    data.when(
      (data) {
        isLoading.value = false;
        update();
        UiConstants.snackBar(
          title: 'Success!',
          message: "MPIN change successfully",
        );
        if (box.read("userRole") == "party") {
          Get.offNamedUntil(AppRoutes.home, (route) => false);
        } else {
          Get.offNamedUntil(AppRoutes.parties, (route) => false);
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

  /// Set Password
  Future<void> setPassword() async {
    isLoading.value = true;
    update();
    final Map<String, dynamic> payload;
    String token = "";
    if (Platform.isAndroid) {
      token = await NotificationService().getDeviceToken();
    }

    if (isVerify.value == true) {
      payload = {
        "mobile": userPhoneController.text,
        "password": userPasswordController.text,
        "confirm_password": userPasswordController.text,
        "fcm_token": token,
      };
    } else {
      payload = {
        "mobile": userPhoneController.text,
        "password": setPasswordController.text,
        "confirm_password": confirmPasswordController.text,
        "fcm_token": token,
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
        if (data.data!.email != "") {
          storage.userEmail(data.data!.email!);
        }

        storage.userRole(data.data!.role!);
        if (data.data!.image != "") {
          storage.userImage(data.data!.image!);
        }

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

  /// Verified or not
  isVerifyChange() {
    isVerify.value = !isVerify.value;
    userPasswordController.clear();
    update();
  }

  /// Profile Update
  Future<void> accountUpdate() async {
    accountUpdateValidate();
    isLoading.value = true;
    update();
    final Map<String, String> payload;

    payload = {"name": nameController.text, "email": emailController.text};

    File? image = imageFilePath.value != null
        ? File(imageFilePath.value!)
        : null;

    final Result<ProfileData, MessageModel> data =
        await ApiClient.accountUpdate(body: payload, image: image);
    data.when(
      (data) {
        imageFilePath.value = null;
        storage.userName(data.profile!.name!);
        storage.userEmail(data.profile!.email!);
        if (data.profile!.image!.isNotEmpty) {
          storage.userImage(data.profile!.image!);
        }
        isLoading.value = false;
        update();
        UiConstants.snackBar(
          title: 'Success!',
          message: "Profile updated successfully",
        );
        if (box.read("userRole") == "party") {
          Get.offNamedUntil(AppRoutes.home, (route) => false);
        } else {
          Get.offNamedUntil(AppRoutes.parties, (route) => false);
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

  void showPicker(context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey[400],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 12),
              _bottomSheetOption(
                icon: Icons.photo_library_outlined,
                text: "Gallery",
                onTap: () async {
                  XFile? image = await ImagePicker().pickImage(
                    source: ImageSource.gallery,
                    imageQuality: 50,
                    maxHeight: 150,
                    maxWidth: 150,
                  );
                  imageFilePath.value = image!.path;
                  update();
                  Get.back();
                },
              ),
              const SizedBox(height: 8),
              _bottomSheetOption(
                icon: Icons.camera_alt_outlined,
                text: "Camera",
                onTap: () async {
                  XFile? image = await ImagePicker().pickImage(
                    source: ImageSource.camera,
                    imageQuality: 50,
                    maxHeight: 150,
                    maxWidth: 150,
                  );
                  imageFilePath.value = image!.path;
                  update();
                  Get.back();
                },
              ),
            ],
          ),
        );
      },
    );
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

  Widget _bottomSheetOption({
    required IconData icon,
    required String text,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
          child: Row(
            children: [
              Icon(icon, color: Colors.black87),
              const SizedBox(width: 10),
              UniversalText(text: text, fontSize: 18),
            ],
          ),
        ),
      ),
    );
  }

  bool accountUpdateValidate() {
    if (nameController.text.isEmpty) {
      UiConstants.snackBar(title: 'Alert!', message: 'Please enter name');
      return false;
    }
    if (emailController.text.isEmpty) {
      UiConstants.snackBar(title: 'Alert!', message: 'Please enter emailId');
      return false;
    }

    return true;
  }
}
