import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PlayerAlbumArt extends StatelessWidget {
  final String imageUrl;

  const PlayerAlbumArt({super.key, required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return Hero(
      tag: 'album_art',
      child: Container(
        width: 320.w,
        height: 320.w,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(8.r),
          child: Image.network(
            imageUrl,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => Container(
              color: Colors.grey[800],
              child: Icon(Icons.music_note,
                  color: Colors.grey[600], size: 100.sp),
            ),
          ),
        ),
      ),
    );
  }
}
