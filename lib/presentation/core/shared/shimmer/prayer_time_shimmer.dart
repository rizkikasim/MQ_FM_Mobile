import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

class PrayerTimeShimmer extends StatelessWidget {
  const PrayerTimeShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    final base = Colors.grey[800]!;
    final highlight = Colors.grey[600]!;

    return RepaintBoundary( // cegah repaint ke parent
      child: Shimmer.fromColors(
        baseColor: base,
        highlightColor: highlight,
        period: const Duration(milliseconds: 1200), // lebih halus
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _shimmerBox(height: 120.h, radius: 20.r),
            SizedBox(height: 10.h),
            _shimmerBox(height: 90.h, radius: 16.r),
          ],
        ),
      ),
    );
  }

  Widget _shimmerBox({required double height, double? radius}) {
    return Container(
      width: double.infinity,
      height: height,
      decoration: BoxDecoration(
        color: Colors.grey[850],
        borderRadius: BorderRadius.circular(radius ?? 12.r),
      ),
    );
  }
}
