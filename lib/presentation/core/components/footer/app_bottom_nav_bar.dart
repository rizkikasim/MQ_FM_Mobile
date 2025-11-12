import 'package:flutter/material.dart';
// Hapus 'flutter_screenutil'—kita tidak membutuhkannya di sini lagi

class AppBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const AppBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  // --- OPTIMASI 1: Cache list item sebagai static const ---
  // Ini dibuat SATU KALI saat compile, tidak pernah di-build ulang.
  static const List<BottomNavigationBarItem> _navBarItems = [
    BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
    BottomNavigationBarItem(
        icon: Icon(Icons.play_arrow_outlined), label: 'Samples'),
    BottomNavigationBarItem(
        icon: Icon(Icons.explore_outlined), label: 'Explore'),
    BottomNavigationBarItem(
        icon: Icon(Icons.bookmark_border), label: 'Library'),
    BottomNavigationBarItem(
        icon: Icon(Icons.play_circle_outline), label: 'Upgrade'),
  ];

  // --- OPTIMASI 2: Pre-calculate const Color ---
  // Colors.grey[600] adalah lookup. Ini adalah nilai hardcode-nya.
  static const Color _unselectedColor = Color(0xFF757575);

  // --- OPTIMASI 3: Ganti .sp dengan const double ---
  // Memanggil .sp adalah fungsi. Ini adalah angka konstan.
  // Ini jauh lebih cepat dan menghindari dependensi ScreenUtil.
  static const double _fontSize = 12.0;

  @override
  Widget build(BuildContext context) {
    // 'build' method ini sekarang HANYA
    // membuat satu widget dengan nilai const/final.
    // Kecepatannya instan.
    return BottomNavigationBar(
      backgroundColor: Colors.black, // const
      type: BottomNavigationBarType.fixed,
      selectedItemColor: Colors.white, // const
      unselectedItemColor: _unselectedColor, // const
      selectedFontSize: _fontSize, // const
      unselectedFontSize: _fontSize, // const
      currentIndex: currentIndex, // Data dari parent
      items: _navBarItems,         // Data dari cache static
      onTap: onTap,                // Callback ke parent
    );
  }
}