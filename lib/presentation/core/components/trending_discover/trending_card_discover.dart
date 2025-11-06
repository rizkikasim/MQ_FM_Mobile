import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TrendingCardData {
  final String imageUrl;
  final String title;

  TrendingCardData({required this.imageUrl, required this.title});
}

class TrendingCardDiscover extends StatelessWidget {
  const TrendingCardDiscover({super.key});

  @override
  Widget build(BuildContext context) {
    final List<TrendingCardData> cardData = [
      TrendingCardData(
        imageUrl: 'assets/images/img_mosque_onboarding.png',
        title: 'motivasi dikala hati lagi galau dan lagi pat...',
      ),
      TrendingCardData(
        imageUrl: 'assets/images/img_mosque_onboarding.png',
        title: 'motivasi dikala hati lagi galau dan lagi pat...',
      ),
      TrendingCardData(
        imageUrl: 'assets/images/img_mosque_onboarding.png',
        title: 'motivasi dikala hati lagi galau dan lagi pat...',
      ),
      TrendingCardData(
        imageUrl: 'assets/images/img_mosque_onboarding.png',
        title: 'Kisah inspiratif para sahabat Nabi yang hijrah',
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(left: 20.w),
          child: Text(
            'Trending Hari Ini',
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
                child: _buildTrendingCard(item.imageUrl, item.title),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildTrendingCard(String imageUrl, String title) {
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
