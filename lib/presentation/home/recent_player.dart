import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fast_cached_network_image/fast_cached_network_image.dart';
import 'package:skeletonizer/skeletonizer.dart';

import 'package:mq_apps/application/podcast/audio/audio_podcast_bloc/audio_podcast_bloc.dart';
import 'package:mq_apps/infrastructure/entities/podcast/audio/audio_podcast.dart';

class RecentPlayer extends StatelessWidget {
  const RecentPlayer({super.key});

  @override
  Widget build(BuildContext context) {
    const int itemsPerPage = 4;

    return BlocBuilder<AudioPodcastBloc, AudioPodcastState>(
      builder: (context, state) {
        return state.maybeWhen(
          loadInProgress: () => _buildSkeleton(itemsPerPage),
          loadFailure: (failure) => Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
            child: Center(
              child: Text(
                'Gagal memuat audio: ${failure.message ?? 'Terjadi kesalahan'}',
                style: TextStyle(color: Colors.redAccent, fontSize: 12.sp),
                textAlign: TextAlign.center,
              ),
            ),
          ),
          loadSuccess: (data) {
            final List<AudioData> songs = data.data ?? [];
            if (songs.isEmpty) {
              return Padding(
                padding: EdgeInsets.all(16.w),
                child: Text(
                  'Belum ada audio tersedia',
                  style: TextStyle(color: Colors.white60, fontSize: 13.sp),
                ),
              );
            }

            // 🔹 Kelompokkan item jadi halaman (max 4 per page)
            final int pageCount =
                (songs.length / itemsPerPage).ceil().clamp(1, songs.length);

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Padding(
                  padding: EdgeInsets.only(left: 16.w, right: 16.w, bottom: 6.h),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Quick picks',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      OutlinedButton(
                        onPressed: () {},
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.white,
                          side: BorderSide(color: Colors.grey[800]!),
                          shape: const StadiumBorder(),
                          padding: EdgeInsets.symmetric(
                            horizontal: 16.w,
                            vertical: 8.h,
                          ),
                        ),
                        child: Text(
                          'Play all',
                          style: TextStyle(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // 🔹 Slider horizontal
                SizedBox(
                  height: 260.h, // tinggi slider
                  child: PageView.builder(
                    controller: PageController(viewportFraction: 0.9),
                    itemCount: pageCount,
                    itemBuilder: (context, pageIndex) {
                      final start = pageIndex * itemsPerPage;
                      final end = (start + itemsPerPage).clamp(0, songs.length);
                      final currentItems = songs.sublist(start, end);

                      return Padding(
                        padding: EdgeInsets.symmetric(horizontal: 8.w),
                        child: Column(
                          children: currentItems
                              .map(
                                (song) => Padding(
                                  padding: EdgeInsets.symmetric(vertical: 8.h),
                                  child: _buildSongTile(song),
                                ),
                              )
                              .toList(),
                        ),
                      );
                    },
                  ),
                ),
              ],
            );
          },
          orElse: () => _buildSkeleton(itemsPerPage),
        );
      },
    );
  }

  Widget _buildSkeleton(int itemsPerPage) {
    return Skeletonizer(
      enabled: true,
      containersColor: Colors.grey[800]!,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          children: List.generate(
            itemsPerPage,
            (_) => Padding(
              padding: EdgeInsets.symmetric(vertical: 8.h),
              child: Container(
                height: 50.h,
                decoration: BoxDecoration(
                  color: Colors.grey[850],
                  borderRadius: BorderRadius.circular(6.r),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSongTile(AudioData song) {
    final thumbnail = song.thumbnail != null && song.thumbnail!.isNotEmpty
        ? 'https://angella-nevoid-becalmingly.ngrok-free.dev${song.thumbnail}'
        : null;

    return Row(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(4.r),
          child: thumbnail != null
              ? FastCachedImage(
                  url: thumbnail,
                  width: 50.w,
                  height: 50.w,
                  fit: BoxFit.cover,
                  fadeInDuration: const Duration(milliseconds: 120),
                  errorBuilder: (context, error, stackTrace) => Container(
                    width: 50.w,
                    height: 50.w,
                    color: Colors.grey[800],
                    child: Icon(Icons.music_note,
                        color: Colors.white, size: 24.sp),
                  ),
                  loadingBuilder: (context, progress) => Container(
                    width: 50.w,
                    height: 50.w,
                    color: Colors.grey[850],
                  ),
                )
              : Container(
                  width: 50.w,
                  height: 50.w,
                  color: Colors.grey[850],
                  child: Icon(Icons.music_note,
                      color: Colors.white30, size: 24.sp),
                ),
        ),
        SizedBox(width: 14.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                song.title ?? '-',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: 4.h),
              Text(
                song.description ?? '',
                style: TextStyle(
                  color: Colors.grey[400],
                  fontSize: 12.sp,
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
    );
  }
}
