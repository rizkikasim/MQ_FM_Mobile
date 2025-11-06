import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ForYouCardData {
  final String imageUrl;
  final String title;

  ForYouCardData({required this.imageUrl, required this.title});
}

class ForYouSection extends StatelessWidget {
  const ForYouSection({super.key});

  @override
  Widget build(BuildContext context) {
    final List<ForYouCardData> cardData = [
      ForYouCardData(
        imageUrl: 'assets/images/img_mosque_onboarding.webp',
        title: 'motivasi dikala hati lagi galau dan lagi pat...',
      ),
      ForYouCardData(
        imageUrl: 'assets/images/img_mosque_onboarding.webp',
        title: 'motivasi dikala hati lagi galau dan lagi pat...',
      ),
      ForYouCardData(
        imageUrl: 'assets/images/img_mosque_onboarding.webp',
        title: 'motivasi dikala hati lagi galau dan lagi pat...',
      ),
      ForYouCardData(
        imageUrl: 'assets/images/img_mosque_onboarding.webp',
        title: 'Kisah inspiratif para sahabat Nabi yang hijrah',
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(left: 20.w),
          child: Text(
            'Untuk Kamu Hari ini',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        SizedBox(height: 16.h),
        SizedBox(
          height: 190.h,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            physics: const ClampingScrollPhysics(),
            itemCount: cardData.length,
            itemBuilder: (context, index) {
              final item = cardData[index];
              final double leftPadding = (index == 0) ? 16.w : 0;
              final double rightPadding =
                  (index == cardData.length - 1) ? 20.w : 12.w;

              return Padding(
                padding: EdgeInsets.only(left: leftPadding, right: rightPadding),
                child: _buildForYouCard(item.imageUrl, item.title),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildForYouCard(String imageUrl, String title) {
    return SizedBox(
      width: 160.w,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5.r),
                image: DecorationImage(
                  image: AssetImage(imageUrl),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          SizedBox(height: 12.h),
          Text(
            title,
            style: TextStyle(
              color: Colors.white.withOpacity(0.85),
              fontSize: 13.sp,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
