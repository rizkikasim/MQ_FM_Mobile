import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PlayerActionButtons extends StatelessWidget {
  const PlayerActionButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildActionButton(Icons.thumb_up, '1.8M'),
          _buildActionButton(Icons.thumb_down, null),
          _buildActionButton(Icons.chat_bubble_outline, '3.1K'),
          _buildActionButton(Icons.playlist_add, 'Save'),
        ],
      ),
    );
  }

  Widget _buildActionButton(IconData icon, String? text) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: Colors.grey[800],
        borderRadius: BorderRadius.circular(24.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white, size: 20.sp),
          if (text != null) SizedBox(width: 8.w),
          if (text != null)
            Text(
              text,
              style: TextStyle(color: Colors.white, fontSize: 14.sp),
            ),
        ],
      ),
    );
  }
}
