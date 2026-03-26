// ignore_for_file: avoid_web_libraries_in_flutter
import 'dart:ui_web' as ui_web;
import 'package:flutter/material.dart';
import 'package:web/web.dart' as web;

/// Web implementation that renders a real HTML <img> element.
///
/// This completely bypasses CanvasKit's XHR-based image loading,
/// avoiding CORS issues when the image server doesn't send
/// Access-Control-Allow-Origin headers.
class PlatformImage extends StatefulWidget {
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
  State<PlatformImage> createState() => _PlatformImageState();
}

class _PlatformImageState extends State<PlatformImage> {
  bool _loaded = false;
  bool _hasError = false;
  late final String _viewType;

  @override
  void initState() {
    super.initState();
    _viewType =
        'product-img-${widget.imageUrl.hashCode}-${identityHashCode(this)}';
    _registerView();
  }

  void _registerView() {
    final objectFit = _boxFitToCss(widget.fit);
    final imageUrl = widget.imageUrl;

    ui_web.platformViewRegistry.registerViewFactory(
      _viewType,
      (int viewId) {
        final img = web.HTMLImageElement()
          ..src = imageUrl
          ..style.width = '100%'
          ..style.height = '100%'
          ..style.objectFit = objectFit
          ..style.display = 'block';

        img.onLoad.listen((_) {
          if (mounted) setState(() => _loaded = true);
        });

        img.onError.listen((_) {
          if (mounted) setState(() => _hasError = true);
        });

        return img;
      },
    );
  }

  String _boxFitToCss(BoxFit fit) {
    switch (fit) {
      case BoxFit.cover:
        return 'cover';
      case BoxFit.contain:
        return 'contain';
      case BoxFit.fill:
        return 'fill';
      case BoxFit.fitWidth:
        return 'cover';
      case BoxFit.fitHeight:
        return 'contain';
      case BoxFit.none:
        return 'none';
      case BoxFit.scaleDown:
        return 'scale-down';
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_hasError) {
      return Container(
        width: widget.width,
        height: widget.height,
        color: Colors.grey.shade200,
        child: Center(
          child: Icon(
            Icons.image_not_supported_outlined,
            size: widget.iconSize,
            color: Colors.grey.shade400,
          ),
        ),
      );
    }

    return Stack(
      children: [
        if (!_loaded)
          Positioned.fill(
            child: Container(
              color: Colors.grey.shade200,
              child: const Center(child: CircularProgressIndicator()),
            ),
          ),
        SizedBox(
          width: widget.width,
          height: widget.height,
          child: HtmlElementView(viewType: _viewType),
        ),
      ],
    );
  }
}
