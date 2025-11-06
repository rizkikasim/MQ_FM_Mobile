import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:mq_apps/domain/core/constant/preference_constants.dart';
import 'package:mq_apps/domain/core/helper/preference_helper.dart';
import 'package:mq_apps/presentation/routes/app_router_path.dart';

class OnboardingPage extends StatelessWidget {
  final String image;
  final String title1;
  final String title2;
  final String subtitle;
  final int pageIndex;
  final int currentPageIndex;
  final int totalPage;
  final AnimationController controller;

  const OnboardingPage({
    super.key,
    required this.image,
    required this.title1,
    required this.title2,
    required this.subtitle,
    required this.pageIndex,
    required this.currentPageIndex,
    required this.controller,
    required this.totalPage,
  });

  Future<void> _onStartPressed(BuildContext context) async {
    final token =
        await getStringValuesPreference(key: PreferenceConstants.accessToken);

    if (token != null && token.isNotEmpty) {
      if (context.mounted) context.go(RoutePaths.bottomNavBar);
    } else {
      if (context.mounted) context.go(RoutePaths.selectPage);
    }
  }

  Widget _buildAnimatedIndicator(int index) {
    bool isActive = index == currentPageIndex;
    double inactiveWidth = 20.w;
    double activeWidth = 40.w;

    return Padding(
      padding: EdgeInsets.only(right: 4.w),
      child: Container(
        width: isActive ? activeWidth : inactiveWidth,
        height: 4.h,
        decoration: BoxDecoration(
          color: Colors.white38,
          borderRadius: BorderRadius.circular(2.r),
        ),
        child: Stack(
          children: [
            AnimatedBuilder(
              animation: controller,
              builder: (context, child) {
                double animatedWidth = 0;
                if (index < currentPageIndex) {
                  animatedWidth = inactiveWidth;
                } else if (isActive) {
                  animatedWidth = controller.value * activeWidth;
                }

                if (index < currentPageIndex) {
                  return Container(
                    width: inactiveWidth,
                    height: 4.h,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(2.r),
                    ),
                  );
                }

                return Container(
                  width: animatedWidth,
                  height: 4.h,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(2.r),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Image.asset(image, fit: BoxFit.cover),
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Colors.black.withOpacity(0.0),
                Colors.black.withOpacity(0.8),
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              stops: const [0.5, 1.0],
            ),
          ),
        ),
        SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Spacer(),
                Text(
                  title1,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 32.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  title2,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 32.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 16.h),
                Text(
                  subtitle,
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.8),
                    fontSize: 16.sp,
                  ),
                ),
                SizedBox(height: 16.h),
                Row(
                  children: List.generate(
                    totalPage,
                    (index) => _buildAnimatedIndicator(index),
                  ),
                ),
                SizedBox(height: 32.h),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: () => _onStartPressed(context),
                    style: OutlinedButton.styleFrom(
                      padding: EdgeInsets.symmetric(vertical: 14.h),
                      foregroundColor: Colors.white,
                      side: BorderSide(
                        color: const Color(0xFFcca63e),
                        width: 1.5.w,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30.r),
                      ),
                      backgroundColor: Colors.black.withOpacity(0.2),
                    ),
                    child: Text(
                      'Yuk, Mulai',
                      style: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 24.h),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
