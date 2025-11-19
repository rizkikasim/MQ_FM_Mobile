import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CategoryHeaderSection extends StatelessWidget {
  final String categoryName;
  final String? description;
  final VoidCallback onBack;

  /// 🔹 Tambahkan imageUrl opsional
  final String? imageUrl;

  const CategoryHeaderSection({
    super.key,
    required this.categoryName,
    required this.onBack,
    this.imageUrl,
    this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // 🔹 Background image (ambil dari API kalau ada)
        Container(
          width: double.infinity,
          height: 300.h,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: NetworkImage(
                imageUrl != null && imageUrl!.isNotEmpty
                    ? imageUrl!
                    : 'https://picsum.photos/800/600', // fallback
              ),
              fit: BoxFit.cover,
            ),
          ),
        ),

        // 🔹 Gradient overlay
        Container(
          width: double.infinity,
          height: 300.h,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.transparent,
                Colors.black.withOpacity(0.1),
                Colors.black.withOpacity(0.8),
                Colors.black,
              ],
              stops: const [0.6, 0.7, 0.9, 1.0],
            ),
          ),
        ),

        // 🔹 Title & Description (agak dinaikkan)
        Positioned(
          bottom: 60.h,
          left: 20.w,
          right: 20.w,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                categoryName,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
              if (description != null && description!.isNotEmpty) ...[
                SizedBox(height: 6.h),
                Text(
                  description!,
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 13.sp,
                    height: 1.4,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ],
          ),
        ),

        // 🔹 Back button
        Positioned(
          top: 40.h,
          left: 16.w,
          child: GestureDetector(
            onTap: onBack,
            child: Container(
              padding: EdgeInsets.all(6.w),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.4),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.arrow_back_ios_new_rounded,
                size: 18,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
