import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:mq_apps/presentation/core/components/settings/part/_activity_item.dart';
import 'package:mq_apps/presentation/core/components/settings/part/_profile_header.dart';

class ProfileSettingPage extends StatefulWidget {
  final String username;
  final String email;
  final String initial;
  final Color avatarBg;
  final Color avatarText;

  /// Relative path dari API, contoh: "uploads/profile_user/xxx.jpg"
  final String? profileImage;

  const ProfileSettingPage({
    super.key,
    required this.username,
    required this.email,
    required this.initial,
    required this.avatarBg,
    required this.avatarText,
    this.profileImage,
  });

  @override
  State<ProfileSettingPage> createState() => _ProfileSettingPageState();
}

class _ProfileSettingPageState extends State<ProfileSettingPage> {
  static const String _baseUrl =
      "https://angella-nevoid-becalmingly.ngrok-free.dev";

  @override
  Widget build(BuildContext context) {
    // Build absolute URL kalau ada relative path
    final String? imageUrl = (widget.profileImage != null &&
            widget.profileImage!.isNotEmpty)
        ? "${_baseUrl}/${widget.profileImage}"
        : null;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Icon(
                  Icons.arrow_back_ios_new_rounded,
                  color: Colors.white,
                  size: 20.r,
                ),
              ),

              SizedBox(height: 28.h),

              ProfileHeader(
                username: widget.username,
                email: widget.email,
                initial: widget.initial,
                avatarBg: widget.avatarBg,
                avatarText: widget.avatarText,
                imageUrl: imageUrl, // ⬅️ kirim URL foto
              ),

              SizedBox(height: 20.h),

              GestureDetector(
                onTap: () => context.pushNamed('editProfile'),
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: 10.h,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8.r),
                    border: Border.all(color: Colors.white12),
                  ),
                  child: Text(
                    "Edit Profile",
                    style: TextStyle(color: Colors.white, fontSize: 14.sp),
                  ),
                ),
              ),

              SizedBox(height: 30.h),

              Text(
                "Your Activity",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),

              SizedBox(height: 20.h),

              ...List.generate(6, (_) => const ActivityItem()),

              SizedBox(height: 10.h),

              Center(
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 22.h),
                  child: Text(
                    "Show More",
                    style: TextStyle(color: Colors.grey, fontSize: 13.sp),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
