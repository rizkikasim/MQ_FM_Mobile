import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fast_cached_network_image/fast_cached_network_image.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:mq_apps/application/auth/user/auth_bloc/auth_bloc.dart';
import 'package:mq_apps/application/podcast/audio/audio_podcast_bloc/audio_podcast_bloc.dart';
import 'package:mq_apps/infrastructure/entities/podcast/audio/audio_podcast.dart';
import 'package:mq_apps/presentation/core/shared/profile/profile_pic.dart';

class SpeedDialSection extends StatelessWidget {
  const SpeedDialSection({super.key});

  static const String _kBaseUrl =
      'https://angella-nevoid-becalmingly.ngrok-free.dev';

  Color _safeHexToColor(String? hex, {required Color fallback}) {
    if (hex == null) return fallback;
    final raw = hex.trim();
    if (raw.isEmpty || raw.toLowerCase() == 'null') return fallback;
    final match =
        RegExp(r'^#?([0-9a-fA-F]{6}|[0-9a-fA-F]{8})$').firstMatch(raw);
    if (match == null) return fallback;

    final value = match.group(1)!;
    final buf = StringBuffer();
    if (value.length == 6) buf.write('ff');
    buf.write(value);
    try {
      return Color(int.parse(buf.toString(), radix: 16));
    } catch (_) {
      return fallback;
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme.apply(
          bodyColor: Colors.white,
          displayColor: Colors.white,
        );

    return Transform.translate(
      offset: const Offset(0, -12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 🔹 Header Auth
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: BlocBuilder<AuthBloc, AuthState>(
              builder: (context, state) {
                return state.maybeWhen(
                  loadInProgress: () => _buildHeaderSkeleton(),
                  loadSuccess: (userAuth) {
                    final user = userAuth.data;
                    final username = user?.username ?? 'Pengguna';
                    final profileImage = user?.profileImage;
                    final primaryHex = user?.profileTheme?.primaryColor;
                    final textHex = user?.profileTheme?.textColor;
                    final initial =
                        user?.profileTheme?.initial ?? username.characters.first;

                    final Color primaryColor = _safeHexToColor(
                      primaryHex,
                      fallback: const Color(0xFFFFD600),
                    );
                    final Color textColor =
                        _safeHexToColor(textHex, fallback: Colors.black);
                    final String? imageUrl =
                        (profileImage?.isNotEmpty ?? false)
                            ? '$_kBaseUrl/$profileImage'
                            : null;

                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        ProfilePic(
                          initial: imageUrl == null ? initial : '',
                          bgColor: primaryColor,
                          textColor: textColor,
                          radius: 28.r,
                          imageUrl: imageUrl,
                          imageFile: null,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Khusus Buat Kamu',
                                style: textTheme.bodySmall?.copyWith(
                                  color: Colors.grey[400],
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 1,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                username,
                                style: textTheme.titleLarge?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          onPressed: () {},
                          icon: const Icon(Icons.chevron_right,
                              color: Colors.white),
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(),
                        ),
                      ],
                    );
                  },
                  orElse: () => _buildHeaderSkeleton(),
                );
              },
            ),
          ),

          const SizedBox(height: 24),

          // 🔹 Konten random dari AudioPodcastBloc
          BlocBuilder<AudioPodcastBloc, AudioPodcastState>(
            builder: (context, state) {
              return state.maybeWhen(
                loadInProgress: () => _buildGridSkeleton(),
                loadFailure: (failure) => Padding(
                  padding:
                      EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                  child: Text(
                    'Gagal memuat rekomendasi audio',
                    style: TextStyle(color: Colors.redAccent, fontSize: 12.sp),
                  ),
                ),
                loadSuccess: (data) {
                  final List<AudioData> songs = List.from(data.data ?? []);
                  if (songs.isEmpty) {
                    return Padding(
                      padding: EdgeInsets.all(16.w),
                      child: Text(
                        'Belum ada rekomendasi tersedia',
                        style:
                            TextStyle(color: Colors.white60, fontSize: 13.sp),
                      ),
                    );
                  }

                  songs.shuffle(Random());
                  const int itemsPerPage = 9; // 3x3 grid per halaman
                  final int pageCount =
                      (songs.length / itemsPerPage).ceil().clamp(1, songs.length);

                  return SizedBox(
                    height: 420.h, // tinggi cukup buat 3x3 grid
                    child: PageView.builder(
                      controller: PageController(viewportFraction: 0.95),
                      physics: const BouncingScrollPhysics(),
                      itemCount: pageCount,
                      itemBuilder: (context, pageIndex) {
                        final start = pageIndex * itemsPerPage;
                        final end = (start + itemsPerPage)
                            .clamp(0, songs.length);
                        final currentItems = songs.sublist(start, end);

                        return Padding(
                          padding: EdgeInsets.symmetric(horizontal: 8.w),
                          child: GridView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: currentItems.length,
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 3,
                              crossAxisSpacing: 12.0,
                              mainAxisSpacing: 12.0,
                              childAspectRatio: 1,
                            ),
                            itemBuilder: (context, index) {
                              final song = currentItems[index];
                              final thumbnail = song.thumbnail != null &&
                                      song.thumbnail!.isNotEmpty
                                  ? '$_kBaseUrl${song.thumbnail}'
                                  : null;
                              return _GridItem(
                                imageUrl: thumbnail,
                                title: song.title ?? '-',
                              );
                            },
                          ),
                        );
                      },
                    ),
                  );
                },
                orElse: () => _buildGridSkeleton(),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderSkeleton() => Skeletonizer(
        enabled: true,
        child: Row(
          children: [
            CircleAvatar(radius: 28, backgroundColor: Colors.white12),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(width: 100.w, height: 14.h, color: Colors.white12),
                SizedBox(height: 6.h),
                Container(width: 60.w, height: 12.h, color: Colors.white12),
              ],
            ),
          ],
        ),
      );

  Widget _buildGridSkeleton() => Skeletonizer(
        enabled: true,
        containersColor: Colors.grey[800]!,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: 9,
            gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 12.0,
              mainAxisSpacing: 12.0,
              childAspectRatio: 1,
            ),
            itemBuilder: (_, __) => Container(
              decoration: BoxDecoration(
                color: Colors.grey[850],
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
        ),
      );
}

class _GridItem extends StatelessWidget {
  final String? imageUrl;
  final String title;

  const _GridItem({
    required this.imageUrl,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Stack(
        fit: StackFit.expand,
        children: [
          imageUrl != null
              ? FastCachedImage(
                  url: imageUrl!,
                  fit: BoxFit.cover,
                  fadeInDuration: const Duration(milliseconds: 120),
                  errorBuilder: (context, error, stackTrace) => Container(
                    color: Colors.grey[800],
                    child: Icon(Icons.music_note,
                        color: Colors.white, size: 28.sp),
                  ),
                )
              : Container(
                  color: Colors.grey[850],
                  child: Icon(Icons.music_note,
                      color: Colors.white30, size: 28.sp),
                ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, Colors.black87],
                ),
              ),
              child: Text(
                title,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
