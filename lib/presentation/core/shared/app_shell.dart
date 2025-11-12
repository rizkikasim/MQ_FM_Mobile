import 'package:flutter/material.dart';
import 'package:mq_apps/presentation/core/components/footer/app_bottom_nav_bar.dart';
import 'package:mq_apps/presentation/core/components/footer/footer_mini_player.dart';
import 'package:mq_apps/presentation/home/home.dart';

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  static const double _miniPlayerHeight = 72; // tinggi fix mini player

  int _currentIndex = 0;
  bool _isPlaying = false;

  // ⚠️ Samain jumlah halaman dengan item nav bar: Home, Samples, Explore, Library, Upgrade (5)
  final List<Widget> _pages = const [
    HomePage(),
    // Samples
    Scaffold(
      backgroundColor: Colors.black,
      body: Center(child: Text('Samples', style: TextStyle(color: Colors.white))),
    ),
    // Explore
    Scaffold(
      backgroundColor: Colors.black,
      body: Center(child: Text('Explore', style: TextStyle(color: Colors.white))),
    ),
    // Library
    Scaffold(
      backgroundColor: Colors.black,
      body: Center(child: Text('Library', style: TextStyle(color: Colors.white))),
    ),
    // Upgrade
    Scaffold(
      backgroundColor: Colors.black,
      body: Center(child: Text('Upgrade', style: TextStyle(color: Colors.white))),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      extendBody: true, // biar body bisa “ngelapisin” area bawah dengan smooth
      body: SafeArea(
        bottom: false,
        child: DefaultTextStyle.merge(
          style: const TextStyle(decoration: TextDecoration.none),
          child: IndexedStack(
            index: _currentIndex,
            children: _pages,
          ),
        ),
      ),

      // 🎵 BATASI TINGGI bottomSheet supaya nggak melar full-screen
      bottomSheet: SafeArea(
        top: false,
        child: Material(
          color: Colors.black,
          elevation: 8,
          child: SizedBox(
            height: _miniPlayerHeight,
            width: double.infinity,
            child: FooterMiniPlayer(
              songTitle: 'Black Out Days (Stay Away)',
              artistName: 'Ian Asher & Phantogram',
              imageUrl: 'https://i.scdn.co/image/ab67616d00004851f7f2ada05c6c2b3e5360662c',
              isPlaying: _isPlaying,
              onPlayPause: () => setState(() => _isPlaying = !_isPlaying),
              onLike: () => debugPrint('Liked!'),
            ),
          ),
        ),
      ),

      bottomNavigationBar: AppBottomNavBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          // guard: pastiin index valid
          if (index >= 0 && index < _pages.length) {
            setState(() => _currentIndex = index);
          }
        },
      ),
    );
  }
}
