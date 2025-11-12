import 'package:flutter/material.dart';
import 'package:mq_apps/presentation/core/components/footer/app_bottom_nav_bar.dart';
import 'package:mq_apps/presentation/core/components/footer/footer_mini_player.dart';

class AppFooter extends StatelessWidget {
  // Data untuk Mini Player (dari prompt sebelumnya)
  final String songTitle;
  final String artistName;
  final String imageUrl;
  final bool isPlaying;
  final VoidCallback onPlayPause;
  final VoidCallback onLike;

  // --- BARU: Data untuk Nav Bar ---
  final int navCurrentIndex;
  final ValueChanged<int> onNavTapped;

  const AppFooter({
    super.key,
    // Data player
    required this.songTitle,
    required this.artistName,
    required this.imageUrl,
    required this.isPlaying,
    required this.onPlayPause,
    required this.onLike,
    // Data nav bar
    required this.navCurrentIndex,
    required this.onNavTapped,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Teruskan data player
          FooterMiniPlayer(
            songTitle: songTitle,
            artistName: artistName,
            imageUrl: imageUrl,
            isPlaying: isPlaying,
            onPlayPause: onPlayPause,
            onLike: onLike,
          ),
          // Teruskan data nav bar
          AppBottomNavBar(
            currentIndex: navCurrentIndex,
            onTap: onNavTapped,
          ),
        ],
      ),
    );
  }
}