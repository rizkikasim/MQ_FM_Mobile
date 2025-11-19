import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:mq_apps/presentation/core/shared/profile/profile_pic.dart';

class Header extends StatelessWidget {
  final VoidCallback onProfileTap;
  final bool isLoading;

  final String? username;
  final String? email;
  final String? initial;
  final String? primary;
  final String? textColor;
  final String? profileImage;

  const Header({
    super.key,
    required this.onProfileTap,
    this.isLoading = false,
    this.username,
    this.email,
    this.initial,
    this.primary,
    this.textColor,
    this.profileImage,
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
    final Color primaryColor =
        _safeHexToColor(primary, fallback: const Color(0xFFFFD600));
    final Color textColor =
        _safeHexToColor(this.textColor, fallback: Colors.black);
    final String initialChar = initial ?? '?';
    final String? imageUrl = (profileImage?.isNotEmpty ?? false)
        ? '$_kBaseUrl/$profileImage'
        : null;

    const Color selectedChipBg = Color(0xFFF5A623);
    const Color unselectedChipBg = Color(0xFF4A4A4A);

    final chipLabels = ['All', 'Podcast', 'Dakwah'];
    return Skeletonizer(
      enabled: isLoading,
      child: Material(
        color: Colors.transparent,
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 16.w),
          child: Row(
            children: [
              ProfilePic(
                initial: imageUrl == null ? initialChar : '',
                bgColor: primaryColor,
                textColor: textColor,
                radius: 22.r,
                imageUrl: imageUrl,
                imageFile: null,
                onTap: onProfileTap,
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: SizedBox(
                  height: 36.h,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: chipLabels.length,
                    separatorBuilder: (_, __) => SizedBox(width: 8.w),
                    itemBuilder: (context, index) {
                      final label = chipLabels[index];
                      return ChoiceChip(
                        label: Text(label),
                        selected: index == 0,
                        onSelected: (_) {},
                        backgroundColor: unselectedChipBg,
                        selectedColor: selectedChipBg,
                        labelStyle: TextStyle(
                          color: index == 0 ? Colors.black : Colors.white,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w500,
                        ),
                        padding: EdgeInsets.symmetric(horizontal: 12.w),
                        showCheckmark: false,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20.r),
                          side: BorderSide.none,
                        ),
                      );
                    },
                    padding: EdgeInsets.only(right: 16.w),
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
