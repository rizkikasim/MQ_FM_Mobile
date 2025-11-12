import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PlayerControls extends StatelessWidget {
  const PlayerControls({super.key});

  @override
  Widget build(BuildContext context) {
    return Transform.translate(
      offset: Offset(0, -20.h),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Icon(Icons.shuffle, color: Colors.white, size: 28.sp),
            Icon(Icons.skip_previous, color: Colors.white, size: 48.sp),
            Container(
              padding: EdgeInsets.all(8.r),
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.play_arrow, color: Colors.black, size: 48.sp),
            ),
            Icon(Icons.skip_next, color: Colors.white, size: 48.sp),
            Icon(Icons.repeat, color: Colors.white, size: 28.sp),
          ],
        ),
      ),
    );
  }
}
