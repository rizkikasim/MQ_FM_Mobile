import 'package:flutter/material.dart';
import 'package:mq_apps/presentation/core/components/drawer/drawer_apps.dart';
import 'package:mq_apps/presentation/core/components/footer/app_bottom_nav_bar.dart';
import 'package:mq_apps/presentation/core/components/footer/footer_mini_player.dart';
import 'package:mq_apps/presentation/home/home.dart';


class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> with SingleTickerProviderStateMixin {
  static const double _miniPlayerHeight = 72;
  int _currentIndex = 0;
  bool _isPlaying = false;

  late AnimationController _controller;
  late double maxSlide;
  late List<Widget> _pages;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 280),
    );

    _pages = [
      HomePage(onProfileTap: toggleDrawer),
      const Scaffold(backgroundColor: Colors.black, body: Center(child: Text('Samples', style: TextStyle(color: Colors.white)))),
      const Scaffold(backgroundColor: Colors.black, body: Center(child: Text('Explore', style: TextStyle(color: Colors.white)))),
      const Scaffold(backgroundColor: Colors.black, body: Center(child: Text('Library', style: TextStyle(color: Colors.white)))),
      const Scaffold(backgroundColor: Colors.black, body: Center(child: Text('Upgrade', style: TextStyle(color: Colors.white)))),
    ];
  }

  void toggleDrawer() {
    _controller.isCompleted ? _controller.reverse() : _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    maxSlide = MediaQuery.of(context).size.width * 0.78;

    return GestureDetector(
      onTap: () {
        if (_controller.isCompleted) _controller.reverse();
      },
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          double slide = maxSlide * _controller.value;

          return Stack(
            children: [
              // ================================
              // 🔵 Drawer dipisah (rapi)
              // ================================
              DrawerApps(width: maxSlide),

              // ================================
              // 🔴 APP utama
              // ================================
              Transform.translate(
                offset: Offset(slide, 0),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12 * _controller.value),
                  child: Scaffold(
                    backgroundColor: Colors.black,
                    extendBody: true,

                    body: SafeArea(
                      bottom: false,
                      child: IndexedStack(
                        index: _currentIndex,
                        children: _pages,
                      ),
                    ),

                    bottomSheet: SafeArea(
                      top: false,
                      child: SizedBox(
                        height: _miniPlayerHeight,
                        child: FooterMiniPlayer(
                          songTitle: 'Black Out Days (Stay Away)',
                          artistName: 'Ian Asher & Phantogram',
                          imageUrl: 'https://i.scdn.co/image/ab67616d00004851f7f2ada05c6c2b3e5360662c',
                          isPlaying: _isPlaying,
                          onPlayPause: () => setState(() => _isPlaying = !_isPlaying),
                          onLike: () {},
                        ),
                      ),
                    ),

                    bottomNavigationBar: AppBottomNavBar(
                      currentIndex: _currentIndex,
                      onTap: (i) => setState(() => _currentIndex = i),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
