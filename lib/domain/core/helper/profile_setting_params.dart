// lib/domain/core/helper/profile_setting_params.dart
import 'package:flutter/material.dart';

class ProfileSettingParams {
  final String username;
  final String email;
  final String initial;
  final Color avatarBg;
  final Color avatarText;

  /// relative path dari API: "uploads/profile_user/xxx.jpg"
  final String? profileImage;

  const ProfileSettingParams({
    required this.username,
    required this.email,
    required this.initial,
    required this.avatarBg,
    required this.avatarText,
    this.profileImage,
  });
}
