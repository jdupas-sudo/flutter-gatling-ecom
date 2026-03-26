import 'package:flutter/material.dart';
import 'product_image_web.dart' if (dart.library.io) 'product_image_native.dart'
    as platform_image;

/// A cross-platform product image widget.
///
/// On **web**: renders a real HTML `<img>` element via `HtmlElementView`,
/// which bypasses CanvasKit's CORS restrictions entirely.
///
/// On **mobile/desktop**: uses `Image.network` with loading/error builders.
class ProductImage extends StatelessWidget {
  final String imageUrl;
  final BoxFit fit;
  final double? width;
  final double? height;
  final double iconSize;

  const ProductImage({
    super.key,
    required this.imageUrl,
    this.fit = BoxFit.cover,
    this.width,
    this.height,
    this.iconSize = 48,
  });

  @override
  Widget build(BuildContext context) {
    return platform_image.PlatformImage(
      imageUrl: imageUrl,
      fit: fit,
      width: width,
      height: height,
      iconSize: iconSize,
    );
  }
}
