import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mq_apps/presentation/core/components/category/category_chip.dart';
import 'package:mq_apps/presentation/home/recent_player.dart';
import 'package:mq_apps/presentation/home/speed_dial.dart';

class HomeContentSection extends StatelessWidget {
  const HomeContentSection({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      physics: const BouncingScrollPhysics(),
      padding: EdgeInsets.only(top: 10.h),
      children: [
        const CategoryChipList(),
        SizedBox(height: 16.h),
        const RepaintBoundary(child: RecentPlayer()),
        SizedBox(height: 24.h),
        const RepaintBoundary(child: SpeedDialSection()),
        SizedBox(height: 14.h),
        SizedBox(height: 140.h),
      ],
    );
  }
}
