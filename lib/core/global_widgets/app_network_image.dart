import 'package:api_test/core/global_widgets/app_loading.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';


enum ImageShape { roundedRectangle, circle }

class ResponsiveNetworkImage extends StatelessWidget {
  final String imageUrl;
  final ImageShape shape;
  final double borderRadius; // used only if shape is roundedRectangle
  final double? widthPercent; // width as % of screen width (0 to 1)
  final double? heightPercent; // height as % of screen height (0 to 1)
  final BoxFit fit;
  final Widget? placeholderWidget;
  final Widget? errorWidget;
  final bool enableFullScreenView; // 👈 Add this
  final VoidCallback? onTap; // 👈 Add this (optional custom tap)
  const ResponsiveNetworkImage({
    super.key,
    required this.imageUrl,
    this.shape = ImageShape.roundedRectangle,
    this.borderRadius = 8.0,
    this.widthPercent,
    this.heightPercent,
    this.fit = BoxFit.cover,
    this.placeholderWidget,
    this.errorWidget,
    this.enableFullScreenView = true, // 👈 Add this (default true)
    this.onTap, // 👈 Add this
  });

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final width =
        widthPercent != null ? screenSize.width * widthPercent! : null;
    final height =
        heightPercent != null ? screenSize.height * heightPercent! : null;

    // Validate URL first. If empty or not a network URL, show placeholder/error widget
    final trimmed = imageUrl.trim();
    final isValidNetworkUrl =
        trimmed.isNotEmpty &&
        (trimmed.startsWith('http://') || trimmed.startsWith('https://'));

    Widget image;
    if (!isValidNetworkUrl) {
      image =
          placeholderWidget ??
          Container(
            width: width ?? double.infinity,
            height: height ?? double.infinity,
            color: Colors.grey[200],
            child:
                errorWidget ??
                const Center(
                  child: Icon(Icons.broken_image, color: Colors.grey, size: 32),
                ),
          );
    } else {
      image = CachedNetworkImage(
        imageUrl: trimmed,
        width: width,
        height: height,
        fit: fit,
        placeholder:
            (context, url) =>
                placeholderWidget ??
                Container(
                  width: width ?? double.infinity,
                  height: height ?? double.infinity,
                  color: Colors.transparent,
                  child: Center(child: loading()),
                ),
        errorWidget:
            (context, url, error) =>
                errorWidget ??
                Container(
                  width: width ?? double.infinity,
                  height: height ?? double.infinity,
                  color: Colors.grey[800],
                  child: const Center(
                    child: Icon(Icons.image, color: Colors.white, size: 40),
                  ),
                ),
      );
    }

    Widget finalImage;
    switch (shape) {
      case ImageShape.circle:
        finalImage = ClipRRect(
          borderRadius: BorderRadius.circular(40),
          child: image,
        );
        break;
      case ImageShape.roundedRectangle:
        finalImage = ClipRRect(
          borderRadius: BorderRadius.circular(borderRadius),
          child: image,
        );
        break;
    }

    // 👇 Add GestureDetector wrapper
    return GestureDetector(
      onTap: () {
        if (onTap != null) {
          onTap!();
        } else if (enableFullScreenView && isValidNetworkUrl) {
          _showFullScreenImage(context, trimmed);
        }
      },
      child: finalImage,
    );
  }
}

void _showFullScreenImage(BuildContext context, String imageUrl) {
  Navigator.of(context).push(
    MaterialPageRoute(
      builder:
          (context) => Scaffold(
            backgroundColor: Colors.black,
            body: Stack(
              children: [
                Center(
                  child: InteractiveViewer(
                    minScale: 0.5,
                    maxScale: 4.0,
                    child: CachedNetworkImage(
                      imageUrl: imageUrl,
                      fit: BoxFit.contain,
                      placeholder: (context, url) => Center(child: loading()),
                      errorWidget:
                          (context, url, error) => const Center(
                            child: Icon(
                              Icons.broken_image,
                              color: Colors.white,
                              size: 64,
                            ),
                          ),
                    ),
                  ),
                ),
                Positioned(
                  top: MediaQuery.of(context).padding.top + 10,
                  right: 10,
                  child: IconButton(
                    icon: const Icon(
                      Icons.close,
                      color: Colors.white,
                      size: 30,
                    ),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ),
              ],
            ),
          ),
    ),
  );
}

/*
-----Rounded rectangle responsive width 90% screen width, height 20% screen height
ResponsiveNetworkImage(
  imageUrl: shop.coverImage,
  shape: ImageShape.roundedRectangle,
  borderRadius: 12,
  widthPercent: 0.9,
  heightPercent: 0.2,
  fit: BoxFit.cover,
  placeholderWidget: loaderCubeGrid(),
),

------Circle avatar with diameter 30% of screen width
ResponsiveNetworkImage(
  imageUrl: user.profileImage,
  shape: ImageShape.circle,
  widthPercent: 0.3,
  heightPercent: 0.3,
  fit: BoxFit.cover,
),


*/
