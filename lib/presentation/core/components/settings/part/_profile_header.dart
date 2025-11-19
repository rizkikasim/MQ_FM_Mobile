import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mq_apps/presentation/core/shared/profile/profile_pic.dart';

class ProfileHeader extends StatelessWidget {
  final String username;
  final String email;

  /// Initial & warna fallback kalau nggak ada foto
  final String initial;
  final Color avatarBg;
  final Color avatarText;

  /// URL foto dari server (opsional)
  final String? imageUrl;

  /// Foto lokal (opsional) – kalau dari edit balik lagi
  final File? imageFile;

  const ProfileHeader({
    super.key,
    required this.username,
    required this.email,
    required this.initial,
    required this.avatarBg,
    required this.avatarText,
    this.imageUrl,
    this.imageFile,
  });

  @override
  Widget build(BuildContext context) {
    final bool showInitial =
        (imageFile == null) && (imageUrl == null || imageUrl!.isEmpty);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        ProfilePic(
          initial: showInitial ? (initial.isEmpty ? "?" : initial) : '',
          bgColor: avatarBg,
          textColor: avatarText,
          radius: 28.r,
          imageUrl: imageUrl,
          imageFile: imageFile,
          onTap: () {},
        ),
        SizedBox(width: 14.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                username,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.2,
                ),
              ),
              SizedBox(height: 6.h),
              Text(
                email,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 14.sp,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
