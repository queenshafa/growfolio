import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class SmartCoverImage extends StatelessWidget {
  final String imageUrl;
  final BoxFit fit;
  final double? width;
  final double? height;

  const SmartCoverImage({
    super.key,
    required this.imageUrl,
    this.fit = BoxFit.cover,
    this.width,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    final isNetwork =
        kIsWeb ||
        imageUrl.startsWith('http://') ||
        imageUrl.startsWith('https://');

    if (isNetwork) {
      return Image.network(
        imageUrl,
        fit: fit,
        width: width,
        height: height,
        errorBuilder: (_, __, ___) => _fallbackBox(),
      );
    }

    return Image.file(
      File(imageUrl),
      fit: fit,
      width: width,
      height: height,
      cacheWidth: 800,
      errorBuilder: (_, __, ___) => _fallbackBox(),
    );
  }

  Widget _fallbackBox() {
    return Container(
      width: width,
      height: height,
      color: const Color(0xFFE2E8F0),
      alignment: Alignment.center,
      child: const Icon(
        Icons.image_not_supported_outlined,
        color: Color(0xFF94A3B8),
      ),
    );
  }
}
