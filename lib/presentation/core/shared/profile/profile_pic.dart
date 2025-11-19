import 'dart:io';
import 'package:flutter/material.dart';

class ProfilePic extends StatelessWidget {
  final String initial;
  final Color bgColor;
  final Color textColor;
  final double radius;
  final VoidCallback? onTap;

  /// Gambar lokal (kamera/galeri)
  final File? imageFile;

  /// Gambar dari server (absolute URL)
  final String? imageUrl;

  const ProfilePic({
    super.key,
    required this.initial,
    required this.bgColor,
    required this.textColor,
    this.radius = 22,
    this.onTap,
    this.imageFile,
    this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    final bool hasLocalImage = imageFile != null;
    final bool hasNetworkImage = imageUrl != null && imageUrl!.isNotEmpty;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(radius),
        child: CircleAvatar(
          radius: radius,
          backgroundColor: bgColor,

          /// Prioritas:
          /// 1. imageFile
          /// 2. imageUrl
          /// 3. initial
          backgroundImage: hasLocalImage
              ? FileImage(imageFile!)
              : (hasNetworkImage ? NetworkImage(imageUrl!) : null)
                  as ImageProvider?,
          child: hasLocalImage || hasNetworkImage
              ? null
              : Text(
                  initial.isEmpty ? "?" : initial,
                  style: TextStyle(
                    color: textColor,
                    fontWeight: FontWeight.bold,
                    fontSize: radius * 0.75,
                  ),
                ),
        ),
      ),
    );
  }
}
