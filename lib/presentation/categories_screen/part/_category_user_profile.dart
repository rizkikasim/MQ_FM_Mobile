import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:mq_apps/application/auth/user/auth_bloc/auth_bloc.dart';
import 'package:mq_apps/presentation/core/shared/profile/profile_pic.dart';

class CategoryUserProfile extends StatelessWidget {
  final int categoryId;
  final VoidCallback? onProfileTap;

  const CategoryUserProfile({
    super.key,
    required this.categoryId,
    this.onProfileTap,
  });

  static const String _kBaseUrl =
      'https://angella-nevoid-becalmingly.ngrok-free.dev';

  Color _safeHexToColor(String? hex, {required Color fallback}) {
    if (hex == null) return fallback;
    final raw = hex.trim();
    if (raw.isEmpty || raw.toLowerCase() == 'null') return fallback;
    final match =
        RegExp(r'^#?([0-9a-fA-F]{6}|[0-9a-fA-F]{8})$').firstMatch(raw);
    if (match == null) return fallback;

    final value = match.group(1)!;
    final buf = StringBuffer();
    if (value.length == 6) buf.write('ff');
    buf.write(value);
    try {
      return Color(int.parse(buf.toString(), radix: 16));
    } catch (_) {
      return fallback;
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        return state.maybeWhen(
          // 🔹 LOADING
          loadInProgress: () => Skeletonizer(
            enabled: true,
            child: Row(
              children: [
                CircleAvatar(
                  radius: 22.r,
                  backgroundColor: Colors.white12,
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 120.w,
                        height: 14.h,
                        color: Colors.white12,
                      ),
                      SizedBox(height: 6.h),
                      Container(
                        width: 80.w,
                        height: 12.h,
                        color: Colors.white12,
                      ),
                    ],
                  ),
                ),
                Text(
                  "#$categoryId",
                  style: TextStyle(
                    color: Colors.white24,
                    fontSize: 12.sp,
                  ),
                ),
              ],
            ),
          ),

          // 🔹 SUCCESS
          loadSuccess: (user) {
            final data = user.data;
            final username = data?.username ?? 'Pengguna';
            final email = data?.email ?? '-';
            final initial = data?.profileTheme?.initial ?? username.characters.first;
            final primaryHex = data?.profileTheme?.primaryColor;
            final textHex = data?.profileTheme?.textColor;
            final profileImage = data?.profileImage;

            final Color primaryColor =
                _safeHexToColor(primaryHex, fallback: const Color(0xFFFFD600));
            final Color textColor =
                _safeHexToColor(textHex, fallback: Colors.black);
            final String? imageUrl = (profileImage?.isNotEmpty ?? false)
                ? '$_kBaseUrl/$profileImage'
                : null;

            return Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                ProfilePic(
                  initial: imageUrl == null ? initial : '',
                  bgColor: primaryColor,
                  textColor: textColor,
                  radius: 22.r,
                  imageUrl: imageUrl,
                  imageFile: null,
                  onTap: onProfileTap,
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        username,
                        style: TextStyle(
                          color: const Color(0xFF8A8A8A),
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w600,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        email,
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 12.sp,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  "#$categoryId",
                  style: TextStyle(
                    color: Colors.grey.shade600,
                    fontSize: 12.sp,
                  ),
                ),
              ],
            );
          },

          // 🔹 BELUM LOGIN
          unauthenticated: () => Row(
            children: [
              CircleAvatar(
                radius: 22.r,
                backgroundColor: Colors.white12,
                child: Icon(Icons.person, color: Colors.grey.shade400, size: 20.r),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Belum login",
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      "-",
                      style: TextStyle(
                        color: Colors.grey.shade700,
                        fontSize: 12.sp,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                "#$categoryId",
                style: TextStyle(
                  color: Colors.grey.shade700,
                  fontSize: 12.sp,
                ),
              ),
            ],
          ),

          // 🔹 DEFAULT
          orElse: () => Row(
            children: [
              CircleAvatar(
                radius: 22.r,
                backgroundColor: Colors.white12,
                child: Icon(Icons.person, color: Colors.grey.shade400, size: 20.r),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Memuat...",
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      "-",
                      style: TextStyle(
                        color: Colors.grey.shade700,
                        fontSize: 12.sp,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                "#$categoryId",
                style: TextStyle(
                  color: Colors.grey.shade700,
                  fontSize: 12.sp,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
