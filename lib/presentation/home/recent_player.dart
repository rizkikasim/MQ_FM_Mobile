import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fast_cached_network_image/fast_cached_network_image.dart';
import 'package:skeletonizer/skeletonizer.dart';

class RecentPlayer extends StatelessWidget {
  const RecentPlayer({super.key});

  final List<QuickPickSong> quickPicks = const [
    QuickPickSong(
      imageUrl: 'https://i.scdn.co/image/ab67616d00004851f7f2ada05c6c2b3e5360662c',
      title: 'Black Out Days (Stay Away)',
      artist: 'Ian Asher & Phantogram',
      plays: '15M plays',
    ),
    QuickPickSong(
      imageUrl: 'https://i.scdn.co/image/ab67616d000048510c336d1f34f2b6de06b64dc5',
      title: 'Nyanyian Surau',
      artist: 'Fourtwnty',
      plays: '7.6M plays',
    ),
    QuickPickSong(
      imageUrl: 'https://i.scdn.co/image/ab67616d0000485198da5f0205dbb9b2c07e2f7a',
      title: 'Make It Bun Dem',
      artist: 'Skrillex & Damian',
      plays: '100M+ plays',
    ),
    QuickPickSong(
      imageUrl: 'https://i.scdn.co/image/ab67616d00004851c52f1dce7a791f7a7c703c49',
      title: 'Let Down',
      artist: 'Radiohead',
      plays: '96M plays',
    ),
    QuickPickSong(
      imageUrl: 'https://i.scdn.co/image/ab67616d00004851e43c2c1e40cf1cf6ef8d4701',
      title: 'The Less I Know The Better',
      artist: 'Tame Impala',
      plays: '85M plays',
    ),
    QuickPickSong(
      imageUrl: 'https://i.scdn.co/image/ab67616d00004851bbd8b06cb2a4f394da9db3f1',
      title: 'Lost',
      artist: 'Frank Ocean',
      plays: '120M plays',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    const int itemsPerPage = 4;
    final int totalPages = (quickPicks.length / itemsPerPage).ceil();
    final PageController controller = PageController(viewportFraction: 0.86);

    // skeleton contoh
    const bool isLoading = false;

    // ---- Hitung tinggi aman per tile
    final textScale = MediaQuery.of(context).textScaleFactor;
    final double baseTile = 50.0 + 16.0 + 8.0; // image + padding + spacing
    final double tileHeight = (baseTile * textScale).ceilToDouble().h;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(left: 16.w, right: 16.w, bottom: 4.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Quick picks',
                strutStyle: const StrutStyle(
                  forceStrutHeight: true,
                  height: 1.2,
                  leading: 0,
                ),
                textHeightBehavior: const TextHeightBehavior(
                  applyHeightToFirstAscent: false,
                  applyHeightToLastDescent: false,
                ),
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22.sp,
                  fontWeight: FontWeight.bold,
                  decoration: TextDecoration.none,
                  decorationThickness: 0,
                ),
              ),
              OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.white,
                  side: BorderSide(color: Colors.grey[800]!),
                  shape: const StadiumBorder(),
                  padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                ),
                child: Text(
                  'Play all',
                  style: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 6.h), // Jarak antar judul dan konten diperkecil

        Skeletonizer(
          enabled: isLoading,
          containersColor: Colors.grey[800]!,
          child: SizedBox(
            height: (itemsPerPage * tileHeight),
            child: PageView.builder(
              controller: controller,
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              itemCount: totalPages,
              itemBuilder: (context, pageIndex) {
                final start = pageIndex * itemsPerPage;
                final end = (start + itemsPerPage) > quickPicks.length
                    ? quickPicks.length
                    : start + itemsPerPage;
                final songsOnPage = quickPicks.sublist(start, end);

                return Padding(
                  padding: EdgeInsets.only(right: 8.w),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: songsOnPage
                        .map((song) => SizedBox(
                              height: tileHeight,
                              child: RepaintBoundary(child: _buildSongTile(song)),
                            ))
                        .toList(),
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSongTile(QuickPickSong song) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(4.r),
            child: FastCachedImage(
              url: song.imageUrl,
              width: 50.w,
              height: 50.w,
              fit: BoxFit.cover,
              fadeInDuration: const Duration(milliseconds: 120),
              errorBuilder: (context, error, stackTrace) => Container(
                width: 50.w,
                height: 50.w,
                color: Colors.grey[800],
                child: Icon(Icons.music_note, color: Colors.white, size: 24.sp),
              ),
              loadingBuilder: (context, progress) => Container(
                width: 50.w,
                height: 50.w,
                color: Colors.grey[850],
              ),
            ),
          ),
          SizedBox(width: 14.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  song.title,
                  textHeightBehavior: const TextHeightBehavior(
                    applyHeightToFirstAscent: false,
                    applyHeightToLastDescent: false,
                  ),
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    decoration: TextDecoration.none,
                    decorationThickness: 0,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 4.h),
                Text(
                  '${song.artist} • ${song.plays}',
                  textHeightBehavior: const TextHeightBehavior(
                    applyHeightToFirstAscent: false,
                    applyHeightToLastDescent: false,
                  ),
                  style: TextStyle(
                    color: Colors.grey[400],
                    fontSize: 12.sp,
                    decoration: TextDecoration.none,
                    decorationThickness: 0,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () {},
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
            icon: Icon(Icons.more_vert, color: Colors.grey[400], size: 20.sp),
          ),
        ],
      ),
    );
  }
}

class QuickPickSong {
  final String imageUrl;
  final String title;
  final String artist;
  final String plays;

  const QuickPickSong({
    required this.imageUrl,
    required this.title,
    required this.artist,
    required this.plays,
  });
}
