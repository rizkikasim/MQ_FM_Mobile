import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mq_apps/presentation/core/components/player/player_action_buttons.dart';
import 'package:mq_apps/presentation/core/components/player/player_album_art.dart';
import 'package:mq_apps/presentation/core/components/player/player_bottom_tabs.dart';
import 'package:mq_apps/presentation/core/components/player/player_controls.dart';
import 'package:mq_apps/presentation/core/components/player/player_seek_bar.dart';
import 'package:mq_apps/presentation/core/components/player/player_song_details.dart';
import 'package:mq_apps/presentation/core/shared/footer/player_header.dart';

class PlayerScreen extends StatefulWidget {
  final String songTitle;
  final String artistName;
  final String imageUrl;

  const PlayerScreen({
    super.key,
    required this.songTitle,
    required this.artistName,
    required this.imageUrl,
  });

  @override
  State<PlayerScreen> createState() => _PlayerScreenState();
}

class _PlayerScreenState extends State<PlayerScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: AnimatedContainer(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
        child: SafeArea(
          top: false,
          bottom: false,
          child: Padding(
            padding: EdgeInsets.only(top: 48.h),
            child: Column(
              children: [
                PlayerHeader(),
                SizedBox(height: 16.h),
                PlayerAlbumArt(imageUrl: widget.imageUrl),
                SizedBox(height: 24.h),
                PlayerSongDetails(
                  title: widget.songTitle,
                  artist: widget.artistName,
                ),
                SizedBox(height: 24.h),
                const PlayerActionButtons(),
                SizedBox(height: 24.h),
                const PlayerSeekBar(),
                SizedBox(height: 20.h),
                const PlayerControls(),
                const Spacer(),
                PlayerBottomTabs(controller: _tabController),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
