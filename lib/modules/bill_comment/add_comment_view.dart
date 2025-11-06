import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../controllers/add_comment_controller.dart';
import '../../../../theme/app_colors.dart';
import '../../../../utils/constants/app_constant_ui/universal_appbar.dart';
import '../../../../utils/constants/app_constant_ui/universal_button.dart';
import '../../../../utils/constants/app_constant_ui/universal_color.dart';
import '../../../../utils/constants/app_constant_ui/universal_loader.dart';
import '../../../../utils/constants/app_constant_ui/universal_text.dart';
import '../../../../utils/constants/app_constant_ui/universal_textfield.dart';

class AddCommentView extends StatelessWidget {
  const AddCommentView({super.key});

  @override
  Widget build(BuildContext context) {
    final args = Get.arguments as Map<String, dynamic>;
    return Scaffold(
      backgroundColor: ColorPalette.greenish,
      appBar: CustomLeadingAppBar(
        appBarTitle: "Add Comment (${args["invoiceNumber"]})",
      ),
      body: GetBuilder<AddCommentController>(
        init: AddCommentController(),
        builder: (controller) {
          return Stack(
            children: [
              SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      UniversalTextFormField(
                        controller: controller.amountController,
                        hintText: "Enter you paid",
                        keyboardType: TextInputType.number,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Amount field cannot be empty";
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: Get.height * 0.02),
                      UniversalTextFormField(
                        controller: controller.commentController,
                        hintText: "Enter your bill comment...",
                        keyboardType: TextInputType.multiline,
                        minLines: 4,
                        maxLines: null,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Comment field cannot be empty";
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: Get.height * 0.02),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: GestureDetector(
                          onTap: () => controller.pickFiles(),
                          child: Container(
                            width: Get.width * 0.4,
                            padding: EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.all(
                                Radius.circular(10),
                              ),
                              gradient: AppGradients.universalButtonColor,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.add, color: ColorPalette.whiteColor),
                                SizedBox(width: Get.width * 0.01),
                                UniversalText(
                                  text: "Add screenshot",
                                  fontSize: 16,
                                  color: ColorPalette.whiteColor,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: Get.height * 0.02),
                      controller.selectedFiles.isEmpty
                          ? const SizedBox()
                          : controller.buildFilePreview(),
                      SizedBox(height: Get.height * 0.02),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          GestureDetector(
                            onTap: () {
                              if (controller.isRecording.value == true) {
                                UiConstants.snackBarDark(
                                  title: 'Info!',
                                  message: "Recording is already going on...",
                                );
                              } else if (controller.recordedFilePath.value !=
                                  null) {
                                UiConstants.snackBarDark(
                                  title: 'Info!',
                                  message: "Please clear audio first",
                                );
                              } else {
                                controller.startRecording();
                              }
                            },
                            child: Container(
                              width: Get.width * 0.4,
                              padding: EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 5,
                              ),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.all(
                                  Radius.circular(10),
                                ),
                                gradient: AppGradients.universalButtonColor,
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.add,
                                    color: ColorPalette.whiteColor,
                                  ),
                                  SizedBox(width: Get.width * 0.01),
                                  UniversalText(
                                    text: "Add voice note",
                                    fontSize: 16,
                                    color: ColorPalette.whiteColor,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          controller.recordedFilePath.value == null
                              ? const SizedBox()
                              : TextButton(
                                  onPressed: () {
                                    controller.clearAudio();
                                  },
                                  child: UniversalText(
                                    text: "Clear",
                                    fontSize: 16,
                                  ),
                                ),
                        ],
                      ),
                      Obx(
                        () => controller.isRecording.value == true
                            ? Center(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Image.asset(
                                      "assets/images/offline_image/recording.gif",
                                      fit: BoxFit.fill,
                                    ),
                                    UniversalText(
                                      text: controller.formatTime(
                                        controller.elapsed.value,
                                      ),
                                      fontSize: 20,
                                      color: ColorPalette.primaryColor,
                                    ),
                                    SizedBox(height: Get.height * 0.02),
                                    UniversalIconButton(
                                      icon: Icons.stop,
                                      fontSize: 16,
                                      onPressed: () =>
                                          controller.stopRecording(),
                                      text: "Stop Recording",
                                    ),
                                  ],
                                ),
                              )
                            : const SizedBox(),
                      ),

                      SizedBox(height: Get.height * 0.02),
                      Obx(() {
                        if (controller.recordedFilePath.value == null) {
                          return const SizedBox();
                        }
                        return Column(
                          children: [
                            UniversalText(
                              text: "Recorded Audio:",
                              fontSize: 16,
                            ),
                            SizedBox(height: Get.height * 0.01),
                            Card(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              elevation: 3,
                              child: Padding(
                                padding: const EdgeInsets.all(12),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Obx(
                                      () => IconButton(
                                        icon: Icon(
                                          controller.isPlaying.value
                                              ? Icons.pause_circle
                                              : Icons.play_circle,
                                          size: 50,
                                          color: Colors.green,
                                        ),
                                        onPressed: controller.togglePlayPause,
                                      ),
                                    ),
                                    Obx(() {
                                      return Slider(
                                        activeColor: ColorPalette.primaryColor,
                                        inactiveColor: ColorPalette.greyColor,
                                        thumbColor: ColorPalette.primaryColor,
                                        value: controller
                                            .position
                                            .value
                                            .inSeconds
                                            .toDouble(),
                                        min: 0,
                                        max:
                                            controller
                                                    .duration
                                                    .value
                                                    .inSeconds >
                                                0
                                            ? controller
                                                  .duration
                                                  .value
                                                  .inSeconds
                                                  .toDouble()
                                            : 1,
                                        onChanged: (value) =>
                                            controller.seekTo(value),
                                      );
                                    }),
                                    Obx(
                                      () => Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            controller.formatTime(
                                              controller.position.value,
                                            ),
                                          ),
                                          Text(
                                            controller.formatTime(
                                              controller.duration.value,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        );
                      }),
                      SizedBox(height: Get.height * 0.04),
                      UniversalButton(
                        onPressed: () {
                          controller.addComment(args["invoiceId"].toString());
                        },
                        text: "SUBMIT",
                      ),
                    ],
                  ),
                ),
              ),
              if (controller.isLoading.value == true) UiConstants.appLoader(),
            ],
          );
        },
      ),
    );
  }
}

recordingDialog({
  required BuildContext context,
  required AddCommentController controller,
}) {
  return AwesomeDialog(
    context: context,
    dialogType: DialogType.info,
    animType: AnimType.bottomSlide,
    dismissOnTouchOutside: false,
    body: Obx(
      () => SizedBox(
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  controller.isRecording.value == true
                      ? Image.asset(
                          "assets/images/offline_image/recording.gif",
                          fit: BoxFit.fill,
                        )
                      : const SizedBox(),
                  controller.isRecording.value == true
                      ? UniversalText(
                          text: controller.formatTime(controller.elapsed.value),
                          fontSize: 20,
                          color: ColorPalette.primaryColor,
                        )
                      : const SizedBox(),
                  SizedBox(height: Get.height * 0.02),
                  controller.isRecording.value == false
                      ? UniversalIconButton(
                          icon: Icons.mic,
                          onPressed: () => controller.startRecording(),
                          text: "Start Recording",
                        )
                      : UniversalIconButton(
                          icon: Icons.stop,
                          onPressed: () => controller.stopRecording(),

                          text: "Stop Recording",
                        ),
                ],
              ),
            ),
            SizedBox(height: Get.height * 0.02),
          ],
        ),
      ),
    ),
    btnOkOnPress: () {},
    btnOkColor: ColorPalette.secondaryColor,
    btnCancelOnPress: () {},
    width: MediaQuery.of(context).size.width,
    dialogBackgroundColor: Colors.white,
    dialogBorderRadius: BorderRadius.circular(10),
    isDense: true, // remove rounded corners
  ).show();
}
