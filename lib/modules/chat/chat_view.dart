import 'dart:io';
import 'package:cherry/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/chat_controller.dart';
import '../../utils/api/api_base_path.dart';
import '../../utils/constants/app_constant_ui/universal_appbar.dart';
import '../../utils/constants/app_constant_ui/universal_color.dart';
import '../../utils/constants/app_constant_ui/universal_loader.dart';
import '../../utils/constants/app_constant_ui/universal_text.dart';
import 'image_preview.dart';

class ChatView extends StatefulWidget {
  const ChatView({super.key});

  @override
  State<ChatView> createState() => _ChatViewState();
}

class _ChatViewState extends State<ChatView> {
  final ChatController controller = Get.put(ChatController());

  @override
  void initState() {
    super.initState();
    controller.init();
  }

  @override
  void dispose() {
    controller.disposeData();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final args = Get.arguments as Map<String, dynamic>;
    return GetBuilder<ChatController>(
      init: ChatController(),
      builder: (controller) {
        return Scaffold(
          backgroundColor: ColorPalette.greenish,
          appBar: AppBar(
            elevation: 5,
            automaticallyImplyLeading: true,
            title: UniversalText(
              text: controller.selectionChatMode.value
                  ? "${controller.selectedChatItems.length} selected"
                  : "Chat (${args["invoiceNumber"]})",
              fontSize: 22,
              color: ColorPalette.whiteColor,
            ),
            leading: controller.selectionChatMode.value
                ? IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: controller.clearSelection,
                  )
                : null,
            actions: controller.selectionChatMode.value
                ? [
                    IconButton(
                      icon: const Icon(Icons.delete),
                      onPressed: controller.deleteSelected,
                    ),
                  ]
                : [],
            flexibleSpace: Container(
              decoration: const BoxDecoration(
                gradient: AppGradients.universalColor,
              ),
            ),
          ),
          body: Stack(
            children: [
              Column(
                children: [
                  Expanded(
                    child: Obx(
                      () => ListView.builder(
                        reverse: true,
                        itemCount: controller.messages.length,
                        itemBuilder: (context, index) {
                          final msg = controller
                              .messages[controller.messages.length - 1 - index];
                          final isSelected = controller.selectedChatItems
                              .contains(msg.id!);
                          return GestureDetector(
                            onLongPress: () {
                              if (msg.isMe == true) {
                                controller.enableSelection(msg.id!);
                              }
                            },
                            onTap: () {
                              if (msg.isMe == true) {
                                if (controller.selectionChatMode.value) {
                                  controller.toggleSelection(msg.id!);
                                }
                              }
                            },
                            // onLongPress: () => controller.setReply(msg),
                            // onHorizontalDragEnd: (details) {
                            //   if (details.primaryVelocity != null) {
                            //     if (details.primaryVelocity! > 0) {
                            //       controller.setReply(msg);
                            //     } else if (details.primaryVelocity! < 0) {
                            //       controller.setReply(msg);
                            //     }
                            //   }
                            // },
                            child: Align(
                              alignment: msg.isMe
                                  ? Alignment.centerRight
                                  : Alignment.centerLeft,
                              child: ConstrainedBox(
                                constraints: BoxConstraints(
                                  maxWidth: Get.width * 0.8,
                                ),
                                child: Container(
                                  margin: const EdgeInsets.symmetric(
                                    vertical: 4,
                                    horizontal: 8,
                                  ),
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: isSelected
                                        ? Colors.blue[100]
                                        : msg.isMe
                                        ? ColorPalette.lightSecondaryColor
                                        : Colors.grey.shade300,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      if (msg.replyTo != null)
                                        Container(
                                          padding: const EdgeInsets.all(6),
                                          margin: const EdgeInsets.only(
                                            bottom: 4,
                                          ),
                                          decoration: BoxDecoration(
                                            color: Colors.black12,
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                          ),
                                          child: Text(
                                            msg.replyTo!.text,
                                            style: const TextStyle(
                                              fontSize: 12,
                                              fontStyle: FontStyle.italic,
                                            ),
                                          ),
                                        ),
                                      msg.isMe == false
                                          ? UniversalText(
                                              text: msg.name.toString(),
                                              fontSize: 14,
                                              color: Colors.redAccent,
                                            )
                                          : const SizedBox(),

                                      if (msg.imagePath!.isNotEmpty)
                                        if (msg.imagePath != null &&
                                            msg.imagePath!.isNotEmpty)
                                          Container(
                                            margin: const EdgeInsets.only(
                                              bottom: 5,
                                              top: 5,
                                            ),
                                            constraints: const BoxConstraints(
                                              maxHeight: 80,
                                            ),
                                            child: Align(
                                              alignment: Alignment.centerLeft,
                                              child: SingleChildScrollView(
                                                scrollDirection:
                                                    Axis.horizontal,
                                                child: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  children: List.generate(msg.imagePath!.length, (
                                                    index,
                                                  ) {
                                                    final imagePath =
                                                        msg.imagePath![index];
                                                    final bool isLocal =
                                                        !imagePath.startsWith(
                                                          'http',
                                                        );

                                                    return Padding(
                                                      padding: EdgeInsets.only(
                                                        right:
                                                            index ==
                                                                msg
                                                                        .imagePath!
                                                                        .length -
                                                                    1
                                                            ? 0
                                                            : 6,
                                                      ),
                                                      child: Stack(
                                                        children: [
                                                          GestureDetector(
                                                            onTap: () {
                                                              Get.to(
                                                                ThumbnailListViewScreen(),
                                                                arguments: {
                                                                  "images": msg
                                                                      .imagePath!,
                                                                  "name":
                                                                      msg.isMe ==
                                                                          false
                                                                      ? msg.name
                                                                      : "You",
                                                                  "dateTime":
                                                                      "${msg.date} ${msg.timeStamp}",
                                                                  "index":
                                                                      index,
                                                                },
                                                              );
                                                            },
                                                            child: ClipRRect(
                                                              borderRadius:
                                                                  BorderRadius.circular(
                                                                    8.0,
                                                                  ),
                                                              child: isLocal
                                                                  ? Image.file(
                                                                      File(
                                                                        imagePath,
                                                                      ),
                                                                      height:
                                                                          80,
                                                                      width: 80,
                                                                      fit: BoxFit
                                                                          .cover,
                                                                    )
                                                                  : Image.network(
                                                                      imagePath,
                                                                      height:
                                                                          80,
                                                                      width: 80,
                                                                      fit: BoxFit
                                                                          .cover,
                                                                    ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    );
                                                  }),
                                                ),
                                              ),
                                            ),
                                          ),
                                      if (msg.audioPath!.isNotEmpty)
                                        if (msg.audioPath != null &&
                                            msg.audioPath!.isNotEmpty)
                                          Card(
                                            margin: EdgeInsets.only(
                                              top: Get.height * 0.005,
                                              bottom: Get.height * 0.005
                                            ),
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                            ),
                                            elevation: 3,
                                            child: Padding(
                                              padding: const EdgeInsets.all(8),
                                              child: Column(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  Obx(
                                                    () => IconButton(
                                                      icon: Icon(
                                                        controller
                                                                .isPlaying
                                                                .value
                                                            ? Icons.pause_circle
                                                            : Icons.play_circle,
                                                        size: 50,
                                                        color: Colors.green,
                                                      ),
                                                      onPressed: () {
                                                        print("AudioPath : ${msg.audioPath!.first}");
                                                        controller
                                                            .togglePlayPause(msg.audioPath!.first);
                                                      },
                                                    ),
                                                  ),
                                                  Obx(() {
                                                    return Slider(
                                                      activeColor: ColorPalette
                                                          .primaryColor,
                                                      inactiveColor:
                                                          ColorPalette
                                                              .greyColor,
                                                      thumbColor: ColorPalette
                                                          .primaryColor,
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
                                                          controller
                                                              .seekTo(value),
                                                    );
                                                  }),
                                                  Obx(
                                                    () => Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceBetween,
                                                      children: [
                                                        Text(
                                                          controller
                                                              .formatTime(
                                                                controller
                                                                    .position
                                                                    .value,
                                                              ),
                                                        ),
                                                        Text(
                                                          controller
                                                              .formatTime(
                                                                controller
                                                                    .duration
                                                                    .value,
                                                              ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                      if (msg.text.isNotEmpty)
                                        UniversalText(
                                          text: msg.text,
                                          fontSize: 16,
                                          color: msg.isMe
                                              ? ColorPalette.whiteColor
                                              : ColorPalette.blackColor,
                                        ),
                                      SizedBox(height: Get.height * 0.005),
                                      UniversalText(
                                        text: "${msg.timeStamp}",
                                        fontSize: 12,
                                        color: msg.isMe
                                            ? Colors.white70
                                            : Colors.black54,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  // Obx(() {
                  //   final reply = controller.replyMessage.value;
                  //   if (reply == null) return const SizedBox.shrink();
                  //
                  //   return Container(
                  //     padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
                  //     color: Colors.black12,
                  //     child: Row(
                  //       children: [
                  //         if (reply.imagePath != "")
                  //           ClipRRect(
                  //             borderRadius: BorderRadius.circular(5),
                  //             child: Image.file(
                  //               File(reply.imagePath!),
                  //               width: 30,
                  //               height: 30,
                  //               fit: BoxFit.cover,
                  //             ),
                  //           ),
                  //         const SizedBox(width: 8),
                  //         Expanded(
                  //           child: Text(
                  //             reply.text.isNotEmpty ? reply.text : "",
                  //             style: const TextStyle(fontStyle: FontStyle.italic),
                  //           ),
                  //         ),
                  //         IconButton(
                  //           icon: const Icon(Icons.close),
                  //           onPressed: controller.clearReply,
                  //         ),
                  //       ],
                  //     ),
                  //   );
                  // }),
                  SafeArea(
                    child: Container(
                      decoration: BoxDecoration(
                        color: ColorPalette.lightSecondaryColor,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        children: [
                          Obx(() {
                            final files = controller.selectedFiles;
                            if (files.isEmpty) return const SizedBox.shrink();

                            return Container(
                              width: Get.width,
                              padding: const EdgeInsets.all(5),
                              child: Container(
                                margin: EdgeInsets.all(3),
                                padding: EdgeInsets.all(7),
                                decoration: BoxDecoration(
                                  color: Colors.black12,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Wrap(
                                      spacing: 10,
                                      runSpacing: 10,
                                      children: List.generate(files.length, (
                                        index,
                                      ) {
                                        final file = files[index];
                                        final isImage =
                                            file.extension!
                                                .toLowerCase()
                                                .contains('jpg') ||
                                            file.extension!
                                                .toLowerCase()
                                                .contains('png') ||
                                            file.extension!
                                                .toLowerCase()
                                                .contains('jpeg');

                                        return Stack(
                                          clipBehavior: Clip.none,
                                          children: [
                                            ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                              child: isImage
                                                  ? Image.file(
                                                      File(file.path!),
                                                      width: 50,
                                                      height: 50,
                                                      fit: BoxFit.cover,
                                                    )
                                                  : Container(
                                                      width: 50,
                                                      height: 50,
                                                      color: Colors.white,
                                                      alignment:
                                                          Alignment.center,
                                                      child: const Icon(
                                                        Icons.picture_as_pdf,
                                                        size: 35,
                                                        color: Colors.red,
                                                      ),
                                                    ),
                                            ),
                                            Positioned(
                                              right: -6,
                                              top: -6,
                                              child: InkWell(
                                                onTap: () => controller
                                                    .removeFile(index),
                                                child: Container(
                                                  decoration:
                                                      const BoxDecoration(
                                                        color: Colors.black54,
                                                        shape: BoxShape.circle,
                                                      ),
                                                  padding: const EdgeInsets.all(
                                                    3,
                                                  ),
                                                  child: const Icon(
                                                    Icons.close,
                                                    color: Colors.white,
                                                    size: 14,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        );
                                      }),
                                    ),
                                    IconButton(
                                      onPressed: controller.removeAllFile,
                                      icon: Icon(
                                        Icons.cancel_rounded,
                                        color: ColorPalette.whiteColor,
                                        size: 25,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          }),
                          Row(
                            children: [
                              IconButton(
                                icon: const Icon(
                                  Icons.image,
                                  color: ColorPalette.primaryColor,
                                ),
                                onPressed: controller.pickFiles,
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: TextField(
                                  controller: controller.textController,
                                  decoration: const InputDecoration(
                                    hintText: "Type a message...",
                                    border: InputBorder.none,
                                  ),
                                ),
                              ),
                              IconButton(
                                icon: const Icon(Icons.send),
                                onPressed: () {
                                  //controller.sendMessage();
                                  controller.addMessage();
                                },
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              if (controller.isLoading.value == true) UiConstants.appLoader(),
            ],
          ),
        );
      },
    );
  }
}
