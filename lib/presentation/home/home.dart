import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mq_apps/presentation/core/shared/header/header.dart';
import 'package:mq_apps/presentation/home/recent_player.dart';
import 'package:mq_apps/presentation/home/speed_dial.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        cacheExtent: 400,
        slivers: [
          const SliverToBoxAdapter(child: Header()),
          SliverPadding(
            padding: EdgeInsets.only(top: 16.h),
            sliver: SliverList(
              delegate: SliverChildListDelegate.fixed([
                const RepaintBoundary(child: RecentPlayer()),
                SizedBox(height: 24.h),
                const RepaintBoundary(child: SpeedDialSection()),
                SizedBox(height: 14.h),
                SizedBox(height: 140.h),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}
