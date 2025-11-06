import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AddBookmarkBottomSheet extends StatelessWidget {
  const AddBookmarkBottomSheet({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 40.w,
            height: 4.h,
            decoration: BoxDecoration(
              color: Colors.grey.shade700,
              borderRadius: BorderRadius.circular(2.r),
            ),
          ),
          SizedBox(height: 24.h),
          _buildBottomSheetItem(
            text: "Podcast Playlist",
            iconBox: Container(
              width: 56.w,
              height: 56.h,
              decoration: BoxDecoration(
                color: const Color(0xFF3B3B3B),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Icon(Icons.mic, color: Colors.white, size: 28.r),
            ),
          ),
          SizedBox(height: 16.h),
          _buildBottomSheetItem(
            text: "Video Podcast Playlist",
            iconBox: Container(
              width: 56.w,
              height: 56.h,
              decoration: BoxDecoration(
                color: const Color(0xFF3B3B3B),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Icon(Icons.videocam, color: Colors.white, size: 28.r),
            ),
          ),
          SizedBox(height: 16.h),
          _buildBottomSheetItem(
            text: "Playlist Favorite",
            iconBox: Container(
              width: 56.w,
              height: 56.h,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFC7823B), Color(0xFF48A14D)],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Icon(Icons.favorite, color: Colors.white, size: 28.r),
            ),
          ),
          SizedBox(height: 24.h),
        ],
      ),
    );
  }

  // Helper widget ini sekarang menjadi bagian dari class
  Widget _buildBottomSheetItem({
    required String text,
    required Widget iconBox,
  }) {
    return Container(
      padding: EdgeInsets.all(8.r),
      decoration: BoxDecoration(
        color: const Color(0xFF2C2C2C),
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Row(
        children: [
          iconBox,
          SizedBox(width: 16.w),
          Text(
            text,
            style: TextStyle(
              color: Colors.white,
              fontSize: 16.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}