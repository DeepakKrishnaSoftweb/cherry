import 'dart:async';
import 'dart:developer';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:multiple_result/multiple_result.dart';

import '../models/chat_model.dart';
import '../models/message_model.dart';
import '../services/api_service.dart';
import '../utils/constants/app_constant_ui/universal_loader.dart';
import '../utils/constants/app_constants/app_strings.dart';

class ChatMessage {
  int? id;
  String text;
  String? name;
  List<String>? imagePath;
  String? timeStamp;
  String? date;
  bool isMe;
  ChatMessage? replyTo;
  DateTime time; // ✅ add this

  ChatMessage({
    required this.text,
    this.id,
    this.imagePath,
    this.name,
    this.timeStamp,
    this.date,
    this.isMe = true,
    this.replyTo,
    DateTime? time,
  }) : time = time ?? DateTime.now(); // default to current time
}

class ChatController extends GetxController {
  RxList<ChatMessage> messages = <ChatMessage>[].obs;
  Rx<ChatMessage?> replyMessage = Rx<ChatMessage?>(null);
  String? tempImagePath;
  final ImagePicker _picker = ImagePicker();
  Rxn<XFile?> selectedImage = Rxn<XFile?>(null);
  final TextEditingController textController = TextEditingController();
  List<PlatformFile> selectedFiles = <PlatformFile>[].obs;
  RxBool isLoading = false.obs;
  RxInt imageIndex = 0.obs;
  var selectedChatItems = [].obs;
  var selectionChatMode = false.obs;

  RxList<Chat> chats = <Chat>[].obs;

  @override
  void onInit() {
    super.onInit();
    chatsByBillId();
    // Timer timer = Timer.periodic(Duration(seconds: 2), (Timer t) {
    //   chatsByBillIdNoLoad();
    // });
  }

  /// Chats
  Future<void> chatsByBillId() async {
    isLoading.value = true;
    final Result<ChatData, MessageModel> data = await ApiClient.chatsByBillId(
      box.read('billId'),
    );
    chats.clear();
    messages.clear();
    data.when(
      (data) {
        chats.value = data.chat!;
        for (int i = 0; i < data.chat!.length; i++) {
          messages.add(
            ChatMessage(
              id: data.chat![i].id!,
              text: data.chat![i].message != null ? data.chat![i].message! : "",
              name: data.chat![i].sender,
              imagePath: data.chat![i].attachments ?? [],
              isMe: data.chat![i].isSelf == true ? true : false,
              timeStamp: data.chat![i].chatTime,
              date: data.chat![i].chatDate,
              replyTo: replyMessage.value,
            ),
          );
        }

        isLoading.value = false;
        update();
      },
      (error) {
        isLoading.value = false;
        update();
        UiConstants.errorSnackBar(
          title: 'Error!',
          message: error.message.toString(),
        );
      },
    );
  }

  /// Chats no load
  Future<void> chatsByBillIdNoLoad() async {
    final Result<ChatData, MessageModel> data = await ApiClient.chatsByBillId(
      box.read('billId'),
    );
    chats.clear();
    messages.clear();
    data.when(
      (data) {
        chats.value = data.chat!;
        for (int i = 0; i < data.chat!.length; i++) {
          messages.add(
            ChatMessage(
              id: data.chat![i].id!,
              text: data.chat![i].message != null ? data.chat![i].message! : "",
              name: data.chat![i].sender,
              imagePath: data.chat![i].attachments ?? [],
              isMe: data.chat![i].isSelf == true ? true : false,
              timeStamp: data.chat![i].chatTime,
              date: data.chat![i].chatDate,
              replyTo: replyMessage.value,
            ),
          );
        }

        isLoading.value = false;
        update();
      },
      (error) {
        isLoading.value = false;
        update();
        UiConstants.errorSnackBar(
          title: 'Error!',
          message: error.message.toString(),
        );
      },
    );
  }

  /// Add Comment
  Future<void> addMessage() async {
    //  if (textController.text.isEmpty) return;
    isLoading.value = true;
    messages.add(
      ChatMessage(
        text: textController.text,
        name: "",
        imagePath: selectedFiles.isNotEmpty
            ? selectedFiles.map((file) => file.path!).toList()
            : [],
        isMe: true,
        timeStamp:
            "${DateTime.now().hour.toString().padLeft(2, '0')}:${DateTime.now().minute.toString().padLeft(2, '0')} ${DateTime.now().hour >= 12 ? "PM" : "AM"}",
        replyTo: replyMessage.value,
      ),
    );
    update();
    final Map<String, String> payload;

    payload = {
      "bill_id": box.read('billId'),
      "receiver_id": box.read('brokerId'),
      "message": textController.text,
    };

    final Result<bool, MessageModel> data = await ApiClient.addChat(
      body: payload,
      images: selectedFiles,
    );

    selectedFiles.clear();
    textController.clear();

    update();
    data.when(
      (data) {
        chatsByBillIdNoLoad();
        isLoading.value = false;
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

  void setReply(ChatMessage message) {
    replyMessage.value = message;
    update();
  }

  void clearReply() {
    replyMessage.value = null;
  }

  void clearImage() {
    selectedImage.value = null;
  }

  void removeFile(int index) {
    selectedFiles.removeAt(index);
    update();
  }

  void removeAllFile() {
    selectedFiles.clear();
    update();
  }

  void updateIndexImage(index) {
    imageIndex = index;
    update();
  }

  Future<void> pickImage() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      selectedImage.value = image;
    }
    // if (image != null) {
    //   sendMessage("", imagePath: image.path);
    // }
  }

  /// Pick files (image)
  Future<void> pickFiles() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.image,
      // allowedExtensions: ['jpg', 'png', 'jpeg', 'pdf'],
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

  /// Chat Delete
  void toggleSelection(int index) {
    if (selectedChatItems.contains(index)) {
      selectedChatItems.remove(index);
    } else {
      selectedChatItems.add(index);
    }

    // if none selected, disable selection mode
    if (selectedChatItems.isEmpty) selectionChatMode.value = false;
    update();
  }

  void enableSelection(int index) {
    selectionChatMode.value = true;
    selectedChatItems.add(index);
    update();
  }

  void clearSelection() {
    selectionChatMode.value = false;
    selectedChatItems.clear();
    update();
  }

  void deleteSelected() {
    print("Deleting items: $selectedChatItems");
    deleteChat();
    update();
  }

  Future<void> deleteChat() async {
    update();
    final Map<String, dynamic> payload;
    payload = {"ids": selectedChatItems.join(',')};

    log('Payload : $payload');
    final Result<bool, MessageModel> data = await ApiClient.deleteChat(payload);
    data.when(
      (data) {
        chatsByBillIdNoLoad();
        UiConstants.snackBar(
          title: 'Delete!',
          message: "Chat deleted successfully.",
        );
        clearSelection();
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
}
