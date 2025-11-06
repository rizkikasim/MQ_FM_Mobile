import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mq_apps/presentation/core/components/bottom_sheet/bottom_sheet_bookmart.dart';

class BookmartScreen extends StatelessWidget {
  const BookmartScreen({super.key});

  void _showAddBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1A1A1A),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      isScrollControlled: true,
      useRootNavigator: true,
      builder: (context) {
        return const AddBookmarkBottomSheet();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    const Color chipColor = Color(0xFF2C2C2C);

    return Scaffold(
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: EdgeInsets.only(
              top: 50.h,
              left: 16.w,
              right: 16.w,
              bottom: 16.h,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        const CircleAvatar(
                          radius: 26,
                          backgroundImage: AssetImage(
                              'assets/images/img_mosque_onboarding.png'),
                        ),
                        SizedBox(width: 10.w),
                        Text(
                          "Bookmark Kamu",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 18.sp,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Icon(Icons.search, color: Colors.white, size: 26.r),
                        SizedBox(width: 12.w),
                        IconButton(
                          icon: Icon(Icons.add, color: Colors.white, size: 26.r),
                          onPressed: () {
                            _showAddBottomSheet(context);
                          },
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 20.h),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _buildFilterChip("Inspiratif", chipColor),
                      SizedBox(width: 8.w),
                      _buildFilterChip("Motivasi", chipColor),
                      SizedBox(width: 8.w),
                      _buildFilterChip("Religi", chipColor),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // --- KODE BARU DIMULAI DI SINI ---
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
              itemCount: 5, // Jumlah item sesuai gambar
              itemBuilder: (context, index) {
                // Panggil helper widget untuk setiap item
                return _buildPlaylistItem();
              },
            ),
          ),
          // --- KODE BARU BERAKHIR DI SINI ---
        ],
      ),
    );
  }

  // Helper widget untuk list item (sesuai gambar baru)
  Widget _buildPlaylistItem() {
    return Padding(
      padding: EdgeInsets.only(bottom: 12.h), // Jarak antar item
      child: Row(
        children: [
          Container(
            width: 70.w,
            height: 70.h,
            decoration: BoxDecoration(
              color: const Color(0xFFD9D9D9), // Warna abu-abu placeholder
              borderRadius: BorderRadius.circular(12.r),
            ),
          ),
          SizedBox(width: 16.w),
          Text(
            "Podcast MQTV",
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

  Widget _buildFilterChip(String label, Color color) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Text(
        label,
        style: TextStyle(color: Colors.white, fontSize: 14.sp),
      ),
    );
  }
}