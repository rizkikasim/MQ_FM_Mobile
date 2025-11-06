// import 'dart:async';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:video_player/video_player.dart';
// import 'package:visibility_detector/visibility_detector.dart';

// class NewEpisodePodcastVideo extends StatefulWidget {
//   final VideoPlayerController controller;
//   const NewEpisodePodcastVideo({super.key, required this.controller});

//   @override
//   State<NewEpisodePodcastVideo> createState() => _NewEpisodePodcastVideoState();
// }

// class _NewEpisodePodcastVideoState extends State<NewEpisodePodcastVideo>
//     with AutomaticKeepAliveClientMixin {
//   late final VideoPlayerController _controller;
//   bool _isVisible = false;
//   bool _isCompleted = false;
//   Timer? _visibilityTimer;

//   @override
//   bool get wantKeepAlive => true;

//   @override
//   void initState() {
//     super.initState();
//     _controller = widget.controller;

//     _controller.addListener(() {
//       if (!_controller.value.isInitialized) return;
//       final pos = _controller.value.position;
//       final dur = _controller.value.duration;
//       if (dur > Duration.zero && pos >= dur && !_isCompleted) {
//         _isCompleted = true;
//         _controller.pause();
//         if (mounted) setState(() {});
//       }
//     });
//   }

//   @override
//   void dispose() {
//     _visibilityTimer?.cancel();
//     _controller.removeListener(() {});
//     super.dispose();
//   }

//   void _handleVisibilityChanged(VisibilityInfo info) {
//     final visible = info.visibleFraction > 0.5;

//     if (visible && !_isVisible) {
//       _isVisible = true;
//       _visibilityTimer?.cancel();
//       _visibilityTimer = Timer(const Duration(milliseconds: 800), () {
//         if (_isVisible && !_isCompleted && mounted) _controller.play();
//       });
//     } else if (!visible && _isVisible) {
//       _isVisible = false;
//       _visibilityTimer?.cancel();
//       if (_controller.value.isPlaying) _controller.pause();
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     super.build(context);

//     const imageUrl = 'https://picsum.photos/seed/demo/100/100';
//     const title = 'Kuy AHH jadi muslim Kece';
//     const channelName = 'Adelia Rahma';
//     const playCount = '20 kali diputar';
//     const timeAgo = '15 menit yang lalu';

//     return VisibilityDetector(
//       key: ObjectKey(widget.controller),
//       onVisibilityChanged: _handleVisibilityChanged,
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // Header
//           Padding(
//             padding: EdgeInsets.symmetric(horizontal: 24.w),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text(
//                   'New Episode',
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontSize: 20.sp,
//                     fontWeight: FontWeight.w500,
//                   ),
//                 ),
//                 Icon(Icons.more_vert, color: Colors.grey[600], size: 22.sp),
//               ],
//             ),
//           ),
//           SizedBox(height: 20.h),

//           // Info Row
//           Padding(
//             padding: EdgeInsets.symmetric(horizontal: 20.w),
//             child: Row(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 CircleAvatar(radius: 28.r, backgroundImage: NetworkImage(imageUrl)),
//                 SizedBox(width: 12.w),
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         title,
//                         style: TextStyle(
//                           color: Colors.white,
//                           fontSize: 16.sp,
//                           fontWeight: FontWeight.bold,
//                         ),
//                         maxLines: 2,
//                         overflow: TextOverflow.ellipsis,
//                       ),
//                       SizedBox(height: 4.h),
//                       Text(
//                         '$channelName · $playCount',
//                         style: TextStyle(
//                           color: Colors.grey[400],
//                           fontSize: 13.sp,
//                         ),
//                         maxLines: 1,
//                         overflow: TextOverflow.ellipsis,
//                       ),
//                       SizedBox(height: 4.h),
//                       Text(
//                         timeAgo,
//                         style: TextStyle(
//                           color: Colors.grey[500],
//                           fontSize: 12.sp,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           SizedBox(height: 16.h),

//           // Video Section
//           Padding(
//             padding: EdgeInsets.symmetric(horizontal: 12.w),
//             child: AspectRatio(
//               aspectRatio: _controller.value.isInitialized
//                   ? _controller.value.aspectRatio
//                   : 16 / 9,
//               child: ClipRRect(
//                 borderRadius: BorderRadius.circular(6.r),
//                 child: Stack(
//                   alignment: Alignment.center,
//                   children: [
//                     _controller.value.isInitialized
//                         ? VideoPlayer(_controller)
//                         : Container(
//                             color: Colors.grey[850],
//                             child: const Center(
//                               child: CircularProgressIndicator(
//                                 color: Colors.white,
//                                 strokeWidth: 2,
//                               ),
//                             ),
//                           ),
//                     // Duration Overlay
//                     Positioned(
//                       left: 10.w,
//                       top: 10.h,
//                       child: Container(
//                         padding: EdgeInsets.symmetric(
//                           horizontal: 8.w,
//                           vertical: 4.h,
//                         ),
//                         decoration: BoxDecoration(
//                           color: Colors.black.withOpacity(0.6),
//                           borderRadius: BorderRadius.circular(6.r),
//                         ),
//                         child: Text(
//                           '10:34',
//                           style: TextStyle(
//                             color: Colors.white,
//                             fontSize: 12.sp,
//                             fontWeight: FontWeight.w500,
//                           ),
//                         ),
//                       ),
//                     ),
//                     // Right Control Column
//                     Positioned(
//                       right: 16.w,
//                       bottom: 20.h,
//                       child: Column(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           const _ControlIcon(icon: Icons.volume_up_outlined),
//                           SizedBox(height: 26.h),
//                           const _ControlIcon(icon: Icons.favorite_border),
//                           SizedBox(height: 26.h),
//                           GestureDetector(
//                             onTap: _togglePlay,
//                             child: Icon(
//                               _controller.value.isPlaying
//                                   ? Icons.pause
//                                   : Icons.play_arrow,
//                               color: Colors.white,
//                               size: 24.sp,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   void _togglePlay() {
//     if (!_controller.value.isInitialized) return;

//     if (_controller.value.isPlaying) {
//       _controller.pause();
//     } else {
//       if (_controller.value.position >= _controller.value.duration) {
//         _controller.seekTo(Duration.zero);
//         _isCompleted = false;
//       }
//       _controller.play();
//     }
//     if (mounted) setState(() {});
//   }
// }

// class _ControlIcon extends StatelessWidget {
//   final IconData icon;
//   const _ControlIcon({required this.icon});

//   @override
//   Widget build(BuildContext context) {
//     return Icon(icon, color: Colors.white, size: 20.sp);
//   }
// }
