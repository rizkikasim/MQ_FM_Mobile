import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fast_cached_network_image/fast_cached_network_image.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:mq_apps/application/podcast/audio/audio_podcast_bloc/audio_podcast_bloc.dart';
import 'package:mq_apps/infrastructure/entities/podcast/audio/audio_podcast.dart';

class CategoryHorizontalList extends StatelessWidget {
  final int categoryId;

  const CategoryHorizontalList({
    super.key,
    required this.categoryId,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 220.h,
      child: BlocBuilder<AudioPodcastBloc, AudioPodcastState>(
        builder: (context, state) {
          return state.maybeWhen(
            loadInProgress: () => _buildSkeleton(),
            loadFailure: (f) => _buildError(f.message),
            loadSuccess: (data) {
              final List<AudioData> items = data.data ?? [];

              final List<AudioData> filtered =
                  items.where((e) => e.categoryId == categoryId).toList();

              if (filtered.isEmpty) {
                return Padding(
                  padding: EdgeInsets.only(top: 8.h), // jarak kecil dari title
                  child: Align(
                    alignment: Alignment.topCenter,
                    child: Container(
                      constraints: BoxConstraints(
                        maxWidth: 320.w,
                      ),
                      padding: EdgeInsets.all(16.w),
                      decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(10.r),
                        border: Border.all(
                          color: Colors.white24,
                          width: 1,
                        ),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Message",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(height: 12.h),
                          Text(
                            "Sorry, content is not available here yet.",
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 14.sp,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }

              return ListView.builder(
                scrollDirection: Axis.horizontal,
                physics: const ClampingScrollPhysics(),
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                itemCount: filtered.length,
                itemBuilder: (context, index) {
                  final item = filtered[index];
                  final thumbnail =
                      item.thumbnail != null && item.thumbnail!.isNotEmpty
                          ? 'https://angella-nevoid-becalmingly.ngrok-free.dev${item.thumbnail}'
                          : null;

                  return Container(
                    width: 140.w,
                    margin: EdgeInsets.only(
                      right: index == filtered.length - 1 ? 0 : 16.w,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12.r),
                          child: thumbnail != null
                              ? FastCachedImage(
                                  url: thumbnail,
                                  width: 140.w,
                                  height: 140.h,
                                  fit: BoxFit.cover,
                                  fadeInDuration:
                                      const Duration(milliseconds: 120),
                                  errorBuilder:
                                      (context, error, stackTrace) => Container(
                                    width: 140.w,
                                    height: 140.h,
                                    color: Colors.grey[800],
                                    child: Icon(
                                      Icons.music_note,
                                      color: Colors.white,
                                      size: 26.sp,
                                    ),
                                  ),
                                  loadingBuilder: (context, progress) =>
                                      Container(
                                    width: 140.w,
                                    height: 140.h,
                                    color: Colors.grey[850],
                                  ),
                                )
                              : Container(
                                  width: 140.w,
                                  height: 140.h,
                                  color: Colors.grey[850],
                                  child: Icon(
                                    Icons.music_note,
                                    color: Colors.white30,
                                    size: 26.sp,
                                  ),
                                ),
                        ),
                        SizedBox(height: 8.h),
                        Text(
                          item.title ?? "-",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.bold,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          item.description ?? "",
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: 12.sp,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  );
                },
              );
            },
            orElse: () => _buildSkeleton(),
          );
        },
      ),
    );
  }

  Widget _buildSkeleton() {
    return Skeletonizer(
      enabled: true,
      containersColor: Colors.grey[800]!,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        physics: const ClampingScrollPhysics(),
        itemCount: 3,
        itemBuilder: (_, __) => Container(
          width: 140.w,
          margin: EdgeInsets.only(right: 16.w),
          child: Column(
            children: [
              Container(
                width: 140.w,
                height: 140.h,
                decoration: BoxDecoration(
                  color: Colors.grey[850],
                  borderRadius: BorderRadius.circular(12.r),
                ),
              ),
              SizedBox(height: 8.h),
              Container(
                width: 120.w,
                height: 14.h,
                color: Colors.grey[850],
              ),
              SizedBox(height: 6.h),
              Container(
                width: 100.w,
                height: 12.h,
                color: Colors.grey[850],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildError(String? msg) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Text(
          msg ?? "Failed to load audio",
          style: TextStyle(color: Colors.redAccent, fontSize: 13.sp),
        ),
      ),
    );
  }
}
