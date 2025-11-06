import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:carousel_slider/carousel_slider.dart';

final List<String> imgList = [
  'assets/images/img_mosque_onboarding.webp',
  'assets/images/img_mosque_onboarding.webp',
  'assets/images/img_mosque_onboarding.webp',
  'assets/images/img_mosque_onboarding.webp',
  'assets/images/img_mosque_onboarding.webp',
];

class CarouselCardHero extends StatefulWidget {
  const CarouselCardHero({super.key});

  @override
  State<CarouselCardHero> createState() => _CarouselCardHeroState();
}

class _CarouselCardHeroState extends State<CarouselCardHero>
    with AutomaticKeepAliveClientMixin {
  final CarouselSliderController _controller = CarouselSliderController();
  final ValueNotifier<int> _current = ValueNotifier(0);
  bool _isPrecached = false;

  @override
  bool get wantKeepAlive => true;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    const targetWidth = 1080;

    if (!_isPrecached && imgList.isNotEmpty) {
      final provider = ResizeImage(
        AssetImage(imgList.first),
        width: targetWidth,
      );
      precacheImage(provider, context);
      _isPrecached = true;
    }
  }

  @override
  void dispose() {
    _current.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    const targetWidth = 1080; // cache decode stabil
    final borderRadius = BorderRadius.circular(12.r);

    return RepaintBoundary(
      child: Column(
        children: [
          CarouselSlider.builder(
            itemCount: imgList.length,
            carouselController: _controller,
            options: CarouselOptions(
              height: 160.h,
              viewportFraction: 0.9,
              padEnds: false,
              // Mematikan autoPlay adalah kunci untuk mengatasi
              // konflik animasi saat scrolling
              autoPlay: false,

              autoPlayInterval: const Duration(seconds: 6),
              autoPlayAnimationDuration: const Duration(milliseconds: 400),
              enableInfiniteScroll: true,
              enlargeCenterPage: false,
              disableCenter: true,
              scrollPhysics: const ClampingScrollPhysics(),
              onPageChanged: (index, reason) => _current.value = index,
            ),
            itemBuilder: (context, index, _) {
              return Container(
                // --- TAMBAHKAN BARIS INI UNTUK SPASI ---
                margin: EdgeInsets.symmetric(horizontal: 8.w),
                // --- ------------------------------- ---
                
                width: double.infinity,
                height: 160.h,
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  borderRadius: borderRadius,
                ),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.asset(
                      imgList[index],
                      fit: BoxFit.cover,
                      cacheWidth: targetWidth,
                      filterQuality: FilterQuality.low,
                    ),
                    // Gradien dihapus dari sini untuk performa raster
                  ],
                ),
              );
            },
          ),
          SizedBox(height: 8.h),
          ValueListenableBuilder<int>(
            valueListenable: _current,
            builder: (_, value, __) {
              return Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  imgList.length,
                  (index) => AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    margin: EdgeInsets.symmetric(horizontal: 3.w),
                    height: 5.h,
                    width: value == index ? 16.w : 6.w,
                    decoration: BoxDecoration(
                      color: value == index
                          ? const Color(0xFF8B704E)
                          : Colors.white.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}