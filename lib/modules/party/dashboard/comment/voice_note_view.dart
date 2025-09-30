import 'package:cherry/controllers/add_comment_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../theme/app_colors.dart';

class VoiceNoteView extends StatelessWidget {
  const VoiceNoteView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AddCommentController());

    return Scaffold(
      appBar: AppBar(title: const Text("Voice Note")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // 🎙 Recording buttons
            Obx(() => Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton.icon(
                  onPressed: controller.isRecording.value
                      ? null
                      : controller.startRecording,
                  icon: const Icon(Icons.mic, color: Colors.black),
                  label: const Text("Start Recording",
                      style: TextStyle(color: Colors.black)),
                ),
                const SizedBox(width: 12),
                ElevatedButton.icon(
                  onPressed: controller.isRecording.value
                      ? controller.stopRecording
                      : null,
                  icon: const Icon(Icons.stop),
                  label: const Text("Stop Recording"),
                ),
              ],
            )),
            const SizedBox(height: 30),

            // 🎧 Show audio player if recorded
            Obx(() {
              if (controller.recordedFilePath.value == null) {
                return const SizedBox();
              }
              return Column(
                children: [
                  const Text("Recorded Audio:",
                      style: TextStyle(fontSize: 16)),
                  const SizedBox(height: 10),
                  Card(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    elevation: 3,
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // ▶️ Play / ⏸ Pause
                          Obx(() => IconButton(
                            icon: Icon(
                              controller.isPlaying.value
                                  ? Icons.pause_circle
                                  : Icons.play_circle,
                              size: 50,
                              color: Colors.green,
                            ),
                            onPressed: controller.togglePlayPause,
                          )),

                          // 📊 Slider progress
                          Obx(() => Slider(
                            activeColor: ColorPalette.primaryColor,
                            inactiveColor: ColorPalette.greyColor,
                            thumbColor: ColorPalette.primaryColor,
                            value: controller.position.value.inSeconds
                                .toDouble(),
                            min: 0,
                            max: controller.duration.value.inSeconds > 0
                                ? controller.duration.value.inSeconds
                                .toDouble()
                                : 1,
                            onChanged: (value) =>
                                controller.seekTo(value),
                          )),

                          // ⏱ Time labels
                          Obx(() => Row(
                            mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,
                            children: [
                              Text(controller
                                  .formatTime(controller.position.value)),
                              Text(controller
                                  .formatTime(controller.duration.value)),
                            ],
                          )),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            })
          ],
        ),
      ),
    );
  }
}
