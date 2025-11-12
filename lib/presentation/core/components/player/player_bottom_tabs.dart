import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PlayerBottomTabs extends StatelessWidget {
  final TabController controller;

  const PlayerBottomTabs({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(bottom: 30.h),
      child: TabBar(
        controller: controller,
        tabs: const [
          Tab(text: 'UP NEXT'),
          Tab(text: 'LYRICS'),
          Tab(text: 'RELATED'),
        ],
        labelColor: Colors.white,
        unselectedLabelColor: Colors.grey,
        indicatorColor: Colors.white,
        indicatorWeight: 2.5,
        labelStyle: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.bold),
        unselectedLabelStyle:
            TextStyle(fontSize: 14.sp, fontWeight: FontWeight.bold),
      ),
    );
  }
}
