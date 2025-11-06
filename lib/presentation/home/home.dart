import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mq_apps/presentation/core/components/carousel/carousel_card_hero.dart';
import 'package:mq_apps/presentation/core/components/category/category_chip.dart';
import 'package:mq_apps/presentation/core/components/for_you/for_you_card.dart';
import 'package:mq_apps/presentation/core/components/header/home_header.dart';
import 'package:mq_apps/presentation/core/components/prayer_time/prayer_time.dart';
import 'package:mq_apps/presentation/core/components/drawer/app_drawer.dart';

class HomeScreen extends StatefulWidget {
  // Terima DUA callback dari BottomNavBar
  final void Function(bool isDrawerOpen) onDrawerChanged;
  final VoidCallback onProfileTapped; // <--- INI YANG BARU

  const HomeScreen({
    super.key,
    required this.onDrawerChanged,
    required this.onProfileTapped, // <--- INI YANG BARU
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final scaffoldBgColor = Theme.of(context).scaffoldBackgroundColor;

    return Scaffold(
      // Sambungkan callback onDrawerChanged
      onDrawerChanged: widget.onDrawerChanged,

      // --- UBAH BAGIAN INI ---
      // Hapus 'const' dan teruskan callback onProfileTapped
      // yang didapat dari widget
      drawer: AppDrawer(
        onProfileTapped: widget.onProfileTapped,
      ),
      // --- AKHIR PERUBAHAN ---

      body: Builder(
        builder: (BuildContext innerContext) {
          return RepaintBoundary(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    const Color(0xFF8B704E).withOpacity(0.5),
                    scaffoldBgColor,
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.center,
                ),
              ),
              child: SafeArea(
                bottom: false,
                child: SingleChildScrollView(
                  physics: const ClampingScrollPhysics(),
                  padding: EdgeInsets.only(bottom: 32.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const HomeHeader(),
                      SizedBox(height: 8.h),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 24.w),
                        child: Text(
                          'Find the ease of praying!',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 22.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      SizedBox(height: 24.h),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        child: const PrayerTimeCard(),
                      ),
                      SizedBox(height: 24.h),
                      const CategoryChipUI(),
                      SizedBox(height: 28.h),
                      const CarouselCardHero(),
                      SizedBox(height: 28.h),
                      const ForYouSection(),
                      SizedBox(height: 24.h),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}