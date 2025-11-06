import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

final double _kHeaderHeight = 1.sh * 0.6;
final EdgeInsets _kHeaderPadding = EdgeInsets.fromLTRB(24.w, 100.h, 24.w, 24.h);
final double _kAvatarRadius = 55.r;
final double _kAvatarPadding = 20.w;
final double _kTitleFontSize = 20.sp;
final double _kButtonHeight = 32.h;
final double _kButtonWidth = 90.w;
final BorderRadius _kShimmerBorderRadius = BorderRadius.circular(4.r);

class ProfileShimmer extends StatelessWidget {
  const ProfileShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    final shimmerBaseColor = Colors.grey[850]!;
    final shimmerHighlightColor = Colors.grey[700]!;

    return Column(
      children: [
        Shimmer.fromColors(
          baseColor: shimmerBaseColor,
          highlightColor: shimmerHighlightColor,
          child: Container(
            height: _kHeaderHeight,
            padding: _kHeaderPadding,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                _ShimmerCircle(size: _kAvatarRadius * 2),
                SizedBox(width: _kAvatarPadding),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _ShimmerLine(width: 180.w, height: _kTitleFontSize),
                    SizedBox(height: 10.h),
                    _ShimmerLine(width: _kButtonWidth, height: _kButtonHeight),
                  ],
                ),
              ],
            ),
          ),
        ),
        Expanded(child: Container(color: Theme.of(context).scaffoldBackgroundColor)),
      ],
    );
  }
}

class _ShimmerLine extends StatelessWidget {
  final double width;
  final double height;
  const _ShimmerLine({required this.width, required this.height});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: _kShimmerBorderRadius,
      ),
    );
  }
}

class _ShimmerCircle extends StatelessWidget {
  final double size;
  const _ShimmerCircle({required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: const BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
      ),
    );
  }
}
