import 'dart:developer';
import 'dart:io';

import 'package:audioplayers/audioplayers.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';

import '../theme/app_colors.dart';
import '../utils/constants/app_constant_ui/universal_text.dart';

class AddCommentController extends GetxController{
  final AudioRecorder _audioRecorder = AudioRecorder();
  final AudioPlayer _audioPlayer = AudioPlayer();

  var isRecording = false.obs;
  var isPlaying = false.obs;
  var recordedFilePath = RxnString();

  var duration = Duration.zero.obs;
  var position = Duration.zero.obs;

  final commentController = TextEditingController();
  final amountController = TextEditingController();
  var selectedFile = Rxn<PlatformFile>();

  @override
  void onInit() {
    super.onInit();
    _audioPlayer.onDurationChanged.listen((d) => duration.value = d);
    _audioPlayer.onPositionChanged.listen((p) => position.value = p);

    _audioPlayer.onPlayerComplete.listen((event) {
      isPlaying.value = false;
      position.value = Duration.zero;
    });
  }

  /// Pick files (image, PDF)
  Future<void> pickFiles() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['jpg', 'png', 'jpeg', 'pdf'],
      allowMultiple: false,
    );

    if (result != null) {
      selectedFile.value = result.files.first;
      update();
    }
  }

  /// Preview selected file
  Widget filePreview(PlatformFile file) {
    String ext = file.extension ?? '';
    if (['jpg', 'jpeg', 'png'].contains(ext.toLowerCase())) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(5),
              child: Image.file(
                File(file.path!),
                width: 30,
                height: 30,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(width: Get.width * 0.02),
            Expanded(
              child: UniversalText(
                text: file.name,
                fontSize: 14,
                color: ColorPalette.primaryColor,
              ),
            ),
          ],
        ),
      );
    } else if (ext.toLowerCase() == 'pdf') {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Row(
          children: [
            const Icon(Icons.picture_as_pdf, size: 30, color: Colors.red),
            SizedBox(width: Get.width * 0.01),
            Expanded(
              child: UniversalText(
                text: file.name,
                fontSize: 14,
                color: ColorPalette.primaryColor,
              ),
            ),
          ],
        ),
      );
    } else {
      return UniversalText(
        text: file.name,
        fontSize: 14,
        color: ColorPalette.primaryColor,
      );
    }
  }

  /// Clear dialog data
  clearSelected() {
    selectedFile.value = null;
    commentController.clear();
    update();
  }

  Future<void> startRecording() async {
    try {
      if (await _audioRecorder.hasPermission()) {
        final dir = await getApplicationDocumentsDirectory();
        final path = '${dir.path}/my_voice_note.m4a';

        await _audioRecorder.start(const RecordConfig(), path: path);

        isRecording.value = true;
        recordedFilePath.value = null; // Clear previous path
      }
    } catch (e) {
      log('Error starting recording: $e');
    }
  }

  Future<void> stopRecording() async {
    try {
      final path = await _audioRecorder.stop();
      isRecording.value = false;
      recordedFilePath.value = path;
    } catch (e) {
      log('Error stopping recording: $e');
    }
  }

  Future<void> togglePlayPause() async {
    if (recordedFilePath.value == null) return;

    if (isPlaying.value) {
      await _audioPlayer.pause();
      isPlaying.value = false;
    } else {
      await _audioPlayer.play(DeviceFileSource(recordedFilePath.value!));
      isPlaying.value = true;
    }
  }

  Future<void> seekTo(double seconds) async {
    final newPos = Duration(seconds: seconds.toInt());
    await _audioPlayer.seek(newPos);
  }

  String formatTime(Duration d) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final minutes = twoDigits(d.inMinutes.remainder(60));
    final seconds = twoDigits(d.inSeconds.remainder(60));
    return "$minutes:$seconds";
  }

  @override
  void onClose() {
    _audioPlayer.dispose();
    super.onClose();
  }
}