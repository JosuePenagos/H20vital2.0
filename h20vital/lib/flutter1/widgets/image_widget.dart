import 'package:flutter/material.dart';

class ImageWidget extends StatelessWidget {
  const ImageWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Image.network(
      'https://www.kindpng.com/picc/m/376-3767523_clip-art-h2o-logo-h2o-logos-hd-png.png',
      width: 180,
      height: 180,
      fit: BoxFit.contain,
    );
  }
}
