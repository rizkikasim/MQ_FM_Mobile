import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PlayerHeader extends StatelessWidget {
  const PlayerHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            onTap: () => Navigator.of(context).pop(),
            child: const Icon(Icons.keyboard_arrow_down,
                color: Colors.white, size: 32),
          ),
          Row(
            children: const [
              Icon(Icons.cast, color: Colors.white, size: 24),
              SizedBox(width: 16),
              Icon(Icons.more_vert, color: Colors.white, size: 24),
            ],
          ),
        ],
      ),
    );
  }
}
