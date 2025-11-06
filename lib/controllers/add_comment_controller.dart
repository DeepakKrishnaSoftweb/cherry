import 'dart:async';
import 'dart:developer';
import 'dart:io';

import 'package:audioplayers/audioplayers.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';

import '../models/message_model.dart';
import '../routes/app_routes.dart';
import '../services/api_service.dart';
import '../theme/app_colors.dart';
import '../utils/constants/app_constant_ui/universal_loader.dart';
import '../utils/constants/app_constant_ui/universal_text.dart';

class AddCommentController extends GetxController {
  RxBool isLoading = false.obs;
  final AudioRecorder _audioRecorder = AudioRecorder();
  final AudioPlayer _audioPlayer = AudioPlayer();

  var isRecording = false.obs;
  var isPlaying = false.obs;
  var recordedFilePath = RxnString();
  var elapsed = Duration.zero.obs;

  Timer? _timer;

  var duration = Duration.zero.obs;
  var position = Duration.zero.obs;

  final commentController = TextEditingController();
  final amountController = TextEditingController();
  List<PlatformFile> selectedFiles = <PlatformFile>[].obs;

  @override
  void onInit() {
    super.onInit();
    recordedFilePath.value = null;

    _audioPlayer.onDurationChanged.listen((d) => duration.value = d);
    _audioPlayer.onPositionChanged.listen((p) => position.value = p);

    _audioPlayer.onPlayerComplete.listen((event) {
      isPlaying.value = false;
      position.value = Duration.zero;
    });
  }

  /// Pick files (image)
  Future<void> pickFiles() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['jpg', 'png', 'jpeg', 'pdf'],
      allowMultiple: true,
    );

    if (result != null) {
      if (result.files.length > 3) {
        UiConstants.snackBar(
          title: 'Limit reached!',
          message: "You can select maximum 3 images",
        );
        final pickedFiles = result.files.take(3).toList();
        selectedFiles.assignAll(pickedFiles);
      } else {
        selectedFiles.assignAll(result.files);
      }

      update();
    }
  }

  void removeFile(int index) {
    selectedFiles.removeAt(index);
    update();
  }

  /// Preview selected file
  Widget buildFilePreview() {
    if (selectedFiles.isEmpty) {
      return const SizedBox.shrink();
    }

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: selectedFiles.length,
      separatorBuilder: (_, __) => const SizedBox(height: 10),
      itemBuilder: (context, index) {
        final file = selectedFiles[index];
        final ext = (file.extension ?? '').toLowerCase();

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // 🔹 Thumbnail / Icon
              if (['jpg', 'jpeg', 'png'].contains(ext))
                ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: Image.file(
                    File(file.path!),
                    width: 45,
                    height: 45,
                    fit: BoxFit.cover,
                  ),
                )
              else if (ext == 'pdf')
                const Icon(Icons.picture_as_pdf, size: 45, color: Colors.red)
              else
                const Icon(
                  Icons.insert_drive_file,
                  size: 45,
                  color: Colors.grey,
                ),

              const SizedBox(width: 10),

              // 🔹 File name
              Expanded(
                child: Text(
                  file.name,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.black87,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),

              // 🔹 Delete button
              GestureDetector(
                onTap: () => removeFile(index),
                child: const Icon(Icons.close, color: Colors.red, size: 20),
              ),
            ],
          ),
        );
      },
    );
  }

  /// Clear dialog data
  clearSelected() {
    selectedFiles.clear();
    commentController.clear();
    amountController.clear();
    clearAudio();
    update();
  }

  /// Clear dialog data
  clearAudio() {
    recordedFilePath.value = null;
    isPlaying.value = false;
    position.value = Duration.zero;
    duration.value = Duration.zero;
    update();
  }

  Future<void> startRecording() async {
    try {
      if (await _audioRecorder.hasPermission()) {
        final dir = await getApplicationDocumentsDirectory();
        final path = '${dir.path}/my_voice_note.m4a';

        // reset slider state BEFORE starting a new recording
        position.value = Duration.zero;
        duration.value = Duration.zero;
        recordedFilePath.value = null;

        await _audioRecorder.start(const RecordConfig(), path: path);

        isRecording.value = true;
        elapsed.value = Duration.zero;

        // start timer
        _timer = Timer.periodic(const Duration(seconds: 1), (timer) async {
          elapsed.value = Duration(seconds: timer.tick);

          // Stop recording automatically after 2 minutes
          if (elapsed.value.inSeconds >= 120) {
            await stopRecording();
          }
        });
        update();
      }
    } catch (e) {
      log('Error starting recording: $e');
    }
  }

  Future<void> stopRecording() async {
    try {
      final path = await _audioRecorder.stop();
      isRecording.value = false;
      _timer?.cancel();

      //reset slider again at stop
      position.value = Duration.zero;
      duration.value = Duration.zero;
      recordedFilePath.value = path;
      update();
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
    update();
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

  /// Add Comment
  Future<void> addComment(String billId) async {
    if (!addCommentValidate()) return;
    isLoading.value = true;
    update();
    final Map<String, String> payload;

    payload = {
      "bill_id": billId,
      "amount": amountController.text,
      "comment": commentController.text,
    };

    File? audioFile = recordedFilePath.value != null
        ? File(recordedFilePath.value!)
        : null;

    final Result<bool, MessageModel> data = await ApiClient.addComment(
      body: payload,
      images: selectedFiles,
      voiceNote: audioFile,
    );
    data.when(
      (data) {
        isLoading.value = false;
        update();
        UiConstants.snackBar(
          title: 'Success!',
          message: "Request sent successfully",
        );
        clearSelected();
        Get.offNamedUntil(AppRoutes.home, (route) => false);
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

  bool addCommentValidate() {
    if (amountController.text.isEmpty) {
      UiConstants.snackBar(
          title: 'Alert!', message: 'Please enter amount');
      return false;
    }
    if (commentController.text.isEmpty) {
      UiConstants.snackBar(
          title: 'Alert!', message: 'Please enter comment');
      return false;
    }

    return true;
  }
}
