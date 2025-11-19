import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import 'package:mq_apps/presentation/core/shared/profile/profile_pic.dart';
import 'package:mq_apps/domain/core/helper/profile_setting_params.dart';

class DrawerHeaderSection extends StatelessWidget {
  final String initial;
  final String username;
  final String email;

  final Color primaryColor;
  final Color textColor;

  /// URL foto penuh untuk preview di drawer
  final String? imageUrl;

  /// Relative path untuk dipass ke ProfileSettingPage
  final String? profileImagePath;

  const DrawerHeaderSection({
    super.key,
    required this.initial,
    required this.username,
    required this.email,
    required this.primaryColor,
    required this.textColor,
    this.imageUrl,
    this.profileImagePath,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        ProfilePic(
          initial: imageUrl == null ? (initial.isEmpty ? '?' : initial) : '',
          bgColor: primaryColor,
          textColor: textColor,
          radius: 30.r,
          imageUrl: imageUrl,
          onTap: () {},
        ),
        SizedBox(width: 16.w),

        Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () {
              context.pushNamed(
                'profileSetting',
                extra: ProfileSettingParams(
                  username: username,
                  email: email,
                  initial: initial,
                  avatarBg: primaryColor,
                  avatarText: textColor,
                  profileImage: profileImagePath, // ⬅️ kirim relative path
                ),
              );
            },
            borderRadius: BorderRadius.circular(6.r),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  username,
                  style: TextStyle(
                    fontSize: 22.sp,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.2,
                  ),
                ),
                SizedBox(height: 8.h),
                Text(
                  "Profile Setting",
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 15.sp,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
