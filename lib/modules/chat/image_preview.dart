import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:photo_view/photo_view.dart';
import 'package:photo_view/photo_view_gallery.dart';

import '../../controllers/chat_controller.dart';
import '../../theme/app_colors.dart';
import '../../utils/constants/app_constant_ui/universal_appbar.dart';

class ImageItem {
  final String path;
  final bool isNetwork;
  ImageItem.network(this.path) : isNetwork = true;
}

class ThumbnailListViewScreen extends StatelessWidget {
  ThumbnailListViewScreen({super.key});
  final ChatController controller = Get.put(ChatController());
  @override
  Widget build(BuildContext context) {
    final args = Get.arguments as Map<String, dynamic>;
    List<ImageItem> imageItems = args["images"]
        .map<ImageItem>((path) {
      return ImageItem.network(path);
    })
        .toList();
    final images = imageItems;

    return GetBuilder<ChatController>(
        init: ChatController(),
        builder: (controller) {

          return Scaffold(
            backgroundColor: ColorPalette.greenish,
            appBar: CustomChatLeadingAppBar(appBarTitle: args["name"],dateTime: args["dateTime"]),
            body: ListView.builder(
              itemCount: images.length,
              itemBuilder: (context, index) {
                final item = images[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 8.0,
                    horizontal: 10.0,
                  ),
                  child: GestureDetector(
                    onTap: () {
                      Get.to(ImagePreviewScreen(images: images, initialIndex: index));
                    },
                    child: Hero(
                      tag: 'imageHero-$index',
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: AspectRatio(
                            aspectRatio: 16 / 9,
                            child: CachedNetworkImage(
                              imageUrl: item.path,
                              fit: BoxFit.cover,
                              placeholder: (c, s) => Container(
                                color: Colors.grey[300],
                                child: const Center(
                                  child: CircularProgressIndicator(),
                                ),
                              ),
                              errorWidget: (c, s, e) => const Center(
                                child: Icon(
                                  Icons.broken_image,
                                  size: 40,
                                  color: Colors.red,
                                ),
                              ),
                            )
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          );
        });
  }
}

class ImagePreviewScreen extends StatefulWidget {
  final List<ImageItem> images;
  final int initialIndex;

  const ImagePreviewScreen({
    super.key,
    required this.images,
    this.initialIndex = 0,
  });

  @override
  State<ImagePreviewScreen> createState() => _ImagePreviewScreenState();
}

class _ImagePreviewScreenState extends State<ImagePreviewScreen> {
  late PageController _pageController;
  late int _currentIndex;

  @override
  void initState() {
    super.initState();
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
    _currentIndex = widget.initialIndex;
    _pageController = PageController(initialPage: widget.initialIndex);
  }

  ImageProvider _providerFor(ImageItem item) {
    if (item.isNetwork) {
      return CachedNetworkImageProvider(item.path);
    } else {
      return FileImage(File(item.path));
    }
  }

  @override
  Widget build(BuildContext context) {
    final images = widget.images;

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          PhotoViewGallery.builder(
            pageController: _pageController,
            itemCount: images.length,
            enableRotation: true,
            builder: (context, index) {
              final item = images[index];
              return PhotoViewGalleryPageOptions(
                imageProvider: _providerFor(item),
                initialScale: PhotoViewComputedScale.contained,
                minScale: PhotoViewComputedScale.contained * 0.8,
                maxScale: PhotoViewComputedScale.covered * 3.0,
                heroAttributes: PhotoViewHeroAttributes(
                  tag: 'imageHero-$index',
                ),
                basePosition: Alignment.center,
              );
            },
            loadingBuilder: (context, event) {
              return const Center(
                child: CircularProgressIndicator(color: Colors.white),
              );
            },
            backgroundDecoration: const BoxDecoration(color: Colors.black),
            onPageChanged: (index) {
              setState(() {
                _currentIndex = index;
              });
            },
            scrollPhysics: const BouncingScrollPhysics(),
          ),
          SafeArea(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  icon: const Icon(Icons.close, color: Colors.white),
                  onPressed: () => Navigator.of(context).pop(),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Text(
                    '${_currentIndex + 1} / ${images.length}',
                    style: const TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            bottom: 20,
            left: 16,
            right: 16,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                IconButton(
                  onPressed: () {
                    // Add download/share logic here
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Download not implemented')),
                    );
                  },
                  icon: const Icon(Icons.download, color: Colors.white),
                ),
                const SizedBox(width: 8),
                IconButton(
                  onPressed: () {
                    final item = images[_currentIndex];
                    // Display image info
                    showModalBottomSheet(
                      context: context,
                      backgroundColor: Colors.grey[900],
                      builder: (ctx) => Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.isNetwork ? 'Network Image' : 'Local Image',
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Path: ${item.path}',
                              style: const TextStyle(color: Colors.white70),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                  icon: const Icon(Icons.info_outline, color: Colors.white),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
    super.dispose();
  }
}
