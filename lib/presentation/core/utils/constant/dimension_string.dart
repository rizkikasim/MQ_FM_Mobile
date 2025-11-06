import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Kelas abstrak untuk menyimpan semua konstanta dimensi aplikasi.
/// Menggunakan ScreenUtil (.h, .w, .sp, .r) untuk responsivitas.
abstract class AppDimens {
  // Private constructor
  AppDimens._();

  // --- SPACING ---
  static final double spaceXS = 8.h;
  static final double spaceS = 10.h;
  static final double spaceM = 16.h;
  static final double spaceL = 24.h;
  static final double spaceXL = 30.h;
  static final double spaceXXL = 32.h;

  // --- PADDING ---
  static final double paddingHScreen = 24.w;
  static final double paddingHOr = 16.w;
  static final double paddingVButton = 16.h;

  // --- FONT SIZES ---
  static final double fontS = 14.sp;
  static final double fontM = 15.sp;
  static final double fontL = 16.sp;
  static final double fontXL = 18.sp;
  static final double fontTitle = 30.sp;

  // --- BORDER & RADIUS ---
  static final double borderRadiusM = 12.r;
  static final double borderWidthM = 1.5;

  // --- COMPONENT SIZES ---
  static final double logoHeight = 80.h;
  static final double socialIconSize = 24.w;
  static final double appleIconSize = 28.sp;

  // --- OTHER ---
  static const double elevationNone = 0.0;
}
