import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CategoryChipShimmer extends StatefulWidget {
  const CategoryChipShimmer({super.key});

  @override
  State<CategoryChipShimmer> createState() => _CategoryChipShimmerState();
}

class _CategoryChipShimmerState extends State<CategoryChipShimmer>
    with SingleTickerProviderStateMixin {
  late final AnimationController _shimmerController;

  @override
  void initState() {
    super.initState();
    _shimmerController = AnimationController.unbounded(vsync: this)
      ..repeat(min: 0, max: 1, period: const Duration(seconds: 2));
  }

  @override
  void dispose() {
    _shimmerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _shimmerController,
      builder: (context, _) {
        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          physics: const ClampingScrollPhysics(),
          child: Row(
            children: List.generate(4, (index) {
              return Padding(
                padding: EdgeInsets.only(left: index == 0 ? 16.w : 8.w),
                child: ShaderMask(
                  shaderCallback: (bounds) {
                    final shimmerPosition = _shimmerController.value;
                    return LinearGradient(
                      begin: Alignment(-1.0 + shimmerPosition * 2, 0),
                      end: Alignment(1.0 + shimmerPosition * 2, 0),
                      colors: [
                        Colors.grey.shade800,
                        Colors.grey.shade700,
                        Colors.grey.shade800,
                      ],
                      stops: const [0.1, 0.5, 0.9],
                    ).createShader(bounds);
                  },
                  blendMode: BlendMode.srcATop,
                  child: Container(
                    height: 35.h,
                    width: 80.w + index * 10.w,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade800,
                      borderRadius: BorderRadius.circular(3.r),
                    ),
                  ),
                ),
              );
            }),
          ),
        );
      },
    );
  }
}
