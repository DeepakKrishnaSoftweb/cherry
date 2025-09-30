import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:cherry/modules/party/dashboard/comment/voice_note_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../controllers/add_comment_controller.dart';
import '../../../../theme/app_colors.dart';
import '../../../../utils/constants/app_constant_ui/universal_appbar.dart';
import '../../../../utils/constants/app_constant_ui/universal_button.dart';
import '../../../../utils/constants/app_constant_ui/universal_text.dart';
import '../../../../utils/constants/app_constant_ui/universal_textfield.dart';

class AddCommentView extends StatelessWidget {
  const AddCommentView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomLeadingAppBar(appBarTitle: "Add Comment"),
      body: GetBuilder<AddCommentController>(
        init: AddCommentController(),
        builder: (controller) {
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                UniversalTextFormField(
                  controller: controller.amountController,
                  hintText: "Enter amount",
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
                  hintText: "Enter your comment...",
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
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                        gradient: const LinearGradient(
                          colors: [
                            ColorPalette.lightSecondaryColor,
                            ColorPalette.secondaryColor,
                            ColorPalette.primaryColor,
                          ],
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                        ),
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
                controller.selectedFile.value == null
                    ? const SizedBox()
                    : controller.filePreview(controller.selectedFile.value!),
                SizedBox(height: Get.height * 0.02),
                Align(
                  alignment: Alignment.centerLeft,
                  child: GestureDetector(
                    onTap: () => Get.to(VoiceNoteView()),
                    child: Container(
                      width: Get.width * 0.4,
                      padding: EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                        gradient: const LinearGradient(
                          colors: [
                            ColorPalette.lightSecondaryColor,
                            ColorPalette.secondaryColor,
                            ColorPalette.primaryColor,
                          ],
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.add, color: ColorPalette.whiteColor),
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
                ),
                SizedBox(height: Get.height * 0.02),
                controller.selectedFile.value == null
                    ? const SizedBox()
                    : const SizedBox(),
                SizedBox(height: Get.height * 0.04),
                UniversalButton(onPressed: () {}, text: "SUBMIT"),
              ],
            ),
          );
        },
      ),
    );
  }
}

dialog({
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
            TextButton(
              onPressed: () {
                controller.pickFiles();
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Icon(Icons.add, color: ColorPalette.primaryColor, size: 23),
                  SizedBox(width: Get.width * 0.005),
                  UniversalText(
                    text: "Add Screenshot",
                    fontSize: 18,
                    color: ColorPalette.primaryColor,
                  ),
                ],
              ),
            ),
            controller.selectedFile.value == null
                ? Center(
                    child: UniversalText(
                      text: "No screenshot selected",
                      fontSize: 14,
                      color: ColorPalette.primaryColor,
                    ),
                  )
                : controller.filePreview(controller.selectedFile.value!),
            // SizedBox(height: Get.height * 0.01),
            TextButton(
              onPressed: () {
                controller.pickFiles();
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Icon(Icons.add, color: ColorPalette.primaryColor, size: 23),
                  SizedBox(width: Get.width * 0.005),
                  UniversalText(
                    text: "Add Voice Note",
                    fontSize: 18,
                    color: ColorPalette.primaryColor,
                  ),
                ],
              ),
            ),
            controller.selectedFile.value == null
                ? Center(
                    child: UniversalText(
                      text: "No voice note selected",
                      fontSize: 14,
                      color: ColorPalette.primaryColor,
                    ),
                  )
                : controller.filePreview(controller.selectedFile.value!),
            SizedBox(height: Get.height * 0.02),
          ],
        ),
      ),
    ),
    btnOkOnPress: () {},
    btnOkColor: ColorPalette.secondaryColor,
    btnCancelOnPress: controller.clearSelected,
    width: MediaQuery.of(context).size.width,
    dialogBackgroundColor: Colors.white,
    dialogBorderRadius: BorderRadius.circular(10),
    isDense: true, // remove rounded corners
  ).show();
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
            controller.isRecording.value == true
                ? Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton.icon(
                        onPressed: controller.isRecording.value
                            ? null
                            : controller.startRecording,
                        icon: const Icon(Icons.mic, color: Colors.black),
                        label: const Text(
                          "Start Recording",
                          style: TextStyle(color: Colors.black),
                        ),
                      ),
                      //const SizedBox(width: 12),
                      // ElevatedButton.icon(
                      //   onPressed: controller.isRecording.value
                      //       ? controller.stopRecording
                      //       : null,
                      //   icon: const Icon(Icons.stop),
                      //   label: const Text("Stop Recording"),
                      // ),
                    ],
                  )
                : const SizedBox(),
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
