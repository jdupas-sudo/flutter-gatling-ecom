import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

/// Native (iOS / Android / Desktop) implementation using Image.network.
class PlatformImage extends StatelessWidget {
  final String imageUrl;
  final BoxFit fit;
  final double? width;
  final double? height;
  final double iconSize;

  const PlatformImage({
    super.key,
    required this.imageUrl,
    this.fit = BoxFit.cover,
    this.width,
    this.height,
    this.iconSize = 48,
  });

  @override
  Widget build(BuildContext context) {
    return Image.network(
      imageUrl,
      fit: fit,
      width: width,
      height: height,
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) return child;
        return Container(
          color: Colors.grey.shade200,
          child: Center(
            child: CircularProgressIndicator(
              value: loadingProgress.expectedTotalBytes != null
                  ? loadingProgress.cumulativeBytesLoaded /
                      loadingProgress.expectedTotalBytes!
                  : null,
            ),
          ),
        );
      },
      errorBuilder: (context, error, stackTrace) {
        if (kDebugMode) {
          debugPrint('Image load error for $imageUrl: $error');
        }
        return Container(
          color: Colors.grey.shade200,
          child: Center(
            child: Icon(
              Icons.image_not_supported_outlined,
              size: iconSize,
              color: Colors.grey.shade400,
            ),
          ),
        );
      },
    );
  }
}
