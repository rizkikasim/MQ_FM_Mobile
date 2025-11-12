// --- OPTIMASI 1: Tambahkan import 'cached_network_image' ---
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mq_apps/presentation/player_mode/player_screen.dart'; // Asumsi path ini

// --- OPTIMASI 2: Ubah ke StatefulWidget untuk Pre-caching ---
class FooterMiniPlayer extends StatefulWidget {
  // --- OPTIMASI 3: Terima data via constructor ---
  // Widget ini harus "dumb" dan menerima data dari
  // state management (Provider, Riverpod, Bloc, etc.)
  final String songTitle;
  final String artistName;
  final String imageUrl;
  final bool isPlaying;
  final VoidCallback onPlayPause;
  final VoidCallback onLike;

  const FooterMiniPlayer({
    super.key,
    required this.songTitle,
    required this.artistName,
    required this.imageUrl,
    this.isPlaying = false,
    required this.onPlayPause,
    required this.onLike,
  });

  @override
  State<FooterMiniPlayer> createState() => _FooterMiniPlayerState();
}

class _FooterMiniPlayerState extends State<FooterMiniPlayer> {
  bool _assetsPrecached = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    
    // --- OPTIMASI 4: Pre-cache asset dari PlayerScreen ---
    // Saat mini-player muncul, kita langsung diam-diam
    // mengunduh gambar versi besar untuk PlayerScreen
    // agar saat di-tap, navigasi instan.
    if (!_assetsPrecached && widget.imageUrl.isNotEmpty) {
      // Kita asumsikan PlayerScreen menggunakan URL yang sama
      // tapi mungkin dalam resolusi lebih besar.
      // Jika URL-nya beda, ganti di sini.
      precacheImage(
        CachedNetworkImageProvider(widget.imageUrl),
        context,
        // Kita juga bisa pre-cache asset lain dari PlayerScreen
        // onError: (e, s) => debugPrint("Gagal pre-cache: $e"),
      );
      _assetsPrecached = true;
    }
  }

  @override
  void didUpdateWidget(covariant FooterMiniPlayer oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Jika lagu berganti (URL gambar berubah),
    // pre-cache gambar baru.
    if (oldWidget.imageUrl != widget.imageUrl && widget.imageUrl.isNotEmpty) {
      precacheImage(
        CachedNetworkImageProvider(widget.imageUrl),
        context,
        // onError: (e, s) => debugPrint("Gagal pre-cache baru: $e"),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    // --- OPTIMASI 5: Pre-calculate warna dengan opacity ---
    // Colors.grey[900]?.withOpacity(0.9) dihitung runtime.
    // 0xFF212121 (grey[900]) dengan 0.9 opacity = 0xE6212121.
    // Ini menghindari layer 'SaveLayer' yang mahal.
    const Color kMiniPlayerColor = Color(0xE6212121);
    
    // Gunakan 'const' untuk widget-widget statis
    const Color kErrorColor = Color(0xFF3b3b3b); // grey[800]
    const placeholder = SizedBox(
      width: 40.0, // Gunakan double, bukan .w di const
      height: 40.0,
      child: DecoratedBox(decoration: BoxDecoration(color: kErrorColor)),
    );

    return GestureDetector(
      onTap: () {
        // Navigasi ke PlayerScreen
        Navigator.of(context).push(_createPlayerRoute());
      },
      child: Container(
        color: kMiniPlayerColor,
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
        child: Row(
          children: [
            Hero(
              tag: 'album_art',
              // --- OPTIMASI 6: flightShuttleBuilder ---
              // Memberi tahu Hero animasi 'apa' yang harus 'terbang'.
              // Ini mencegah Hero mencoba menganimasi ClipRRect,
              // dan hanya fokus pada gambar, membuat transisi lebih halus.
              flightShuttleBuilder: (
                flightContext,
                animation,
                flightDirection,
                fromHeroContext,
                toHeroContext,
              ) {
                final Hero toHero = toHeroContext.widget as Hero;
                // Kita terbangkan widget tujuan (PlayerScreen)
                // agar scale-up terlihat mulus.
                return toHero.child;
              },
              child: ClipRRect(
                borderRadius: BorderRadius.circular(4.r),
                // --- OPTIMASI 7: Gunakan CachedNetworkImage ---
                child: CachedNetworkImage(
                  imageUrl: widget.imageUrl,
                  width: 40.w,
                  height: 40.w,
                  fit: BoxFit.cover,
                  // Tampilkan placeholder saat loading
                  placeholder: (context, url) => placeholder,
                  // Tampilkan placeholder jika error
                  errorWidget: (context, url, error) => placeholder,
                  // Fade-in saat gambar selesai di-load
                  fadeInDuration: const Duration(milliseconds: 150),
                ),
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.songTitle,
                    // --- OPTIMASI 8: Gunakan const TextStyle ---
                    // Mencegah TextStyle di-build ulang.
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14.0, // Gunakan double, bukan .sp di const
                      fontWeight: FontWeight.w500,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    widget.artistName,
                    style: const TextStyle(
                      color: Color(0xFFBDBDBD), // Colors.grey[400]
                      fontSize: 12.0,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            
            // --- OPTIMASI 9: Gunakan const Icon & padding ---
            // Juga, logika 'onPressed' harus dari constructor.
            IconButton(
              // Gunakan const padding jika memungkinkan
              padding: const EdgeInsets.all(8.0),
              icon: const Icon(Icons.thumb_up_alt_outlined, color: Colors.white),
              onPressed: widget.onLike,
            ),
            IconButton(
              padding: const EdgeInsets.all(8.0),
              icon: Icon(
                widget.isPlaying ? Icons.pause : Icons.play_arrow,
                color: Colors.white,
                size: 30.sp,
              ),
              onPressed: widget.onPlayPause,
            ),
          ],
        ),
      ),
    );
  }

  // --- OPTIMASI 10: PageRouteBuilder yang Dioptimasi ---
  Route _createPlayerRoute() {
    return PageRouteBuilder(
      // Buat transisi sedikit lebih cepat
      transitionDuration: const Duration(milliseconds: 400),
      reverseTransitionDuration: const Duration(milliseconds: 350),

      // --- PENTING: Jadikan 'opaque: false' ---
      // Ini memberi tahu Flutter untuk tidak me-render halaman
      // DI BAWAH PlayerScreen. Halaman 'home' tetap
      // terlihat di belakang, membuat transisi modal terasa
      // jauh lebih ringan dan cepat.
      opaque: false,

      // Tambahkan barrier color untuk efek modal
      barrierColor: Colors.black.withOpacity(0.6),
      
      pageBuilder: (context, animation, secondaryAnimation) =>
          // Kirim data ke PlayerScreen
          PlayerScreen(
        songTitle: widget.songTitle,
        artistName: widget.artistName,
        imageUrl: widget.imageUrl,
      ),
      
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        // Gunakan kurva yang lebih responsif
        final curved =
            CurvedAnimation(parent: animation, curve: Curves.fastOutSlowIn);

        // Hanya gunakan SlideTransition.
        // Menggabungkan Slide, Scale, dan Fade (seperti kode Anda)
        // sangat berat. Cukup Slide-up (seperti modal sheet)
        // adalah yang paling cepat dan umum untuk player.
        return SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0, 1),
            end: Offset.zero,
          ).animate(curved),
          child: child,
        );
      },
    );
  }
}

// --- CONTOH PENGGUNAAN ---
// Di halaman Home Anda, Anda akan memanggilnya seperti ini:

/*
class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Dapatkan state lagu dari Provider/Riverpod/Bloc
    final currentSong = ...; 
    final isPlaying = ...;

    return Scaffold(
      body: Stack(
        children: [
          // Konten halaman Anda (ListView, etc.)
          YourMainContent(),

          // Mini player menempel di bawah
          Align(
            alignment: Alignment.bottomCenter,
            child: FooterMiniPlayer(
              songTitle: currentSong.title,
              artistName: currentSong.artist,
              imageUrl: currentSong.imageUrl,
              isPlaying: isPlaying,
              onPlayPause: () {
                // Panggil state management
              },
              onLike: () {
                // Panggil state management
              },
            ),
          ),
        ],
      ),
    );
  }
}
*/