import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:mq_apps/presentation/core/components/profile/profile_header.dart';
import 'package:mq_apps/presentation/core/components/profile/profile_shimmer.dart';
import 'package:mq_apps/presentation/core/components/profile/profile_back_button.dart';
import 'package:mq_apps/presentation/routes/app_router_path.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadProfileData();
  }

  Future<void> _loadProfileData() async {
    await Future.delayed(const Duration(seconds: 2));
    if (mounted) setState(() => _isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    final scaffoldBgColor = Theme.of(context).scaffoldBackgroundColor;
    final gradientColor = const Color(0xFF8B704E).withOpacity(0.6);

    return Scaffold(
      backgroundColor: scaffoldBgColor,
      body: Stack(
        children: [
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            child: _isLoading
                ? ProfileShimmer(key: const ValueKey('shimmer'))
                : SingleChildScrollView(
                    key: const ValueKey('content'),
                    padding: EdgeInsets.only(bottom: 40.h),
                    child: Column(
                      children: [
                        ProfileHeader(
                          scaffoldBgColor: scaffoldBgColor,
                          gradientColor: gradientColor,
                        ),
                        SizedBox(height: 24.h),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 20.w),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              _buildActionButton(
                                context,
                                label: '🗂️ Buat Category',
                                onPressed: () {
                                  context.push(
                                    RoutePaths.createCategory,
                                  ); // ✅ navigasi otomatis
                                },
                              ),

                              SizedBox(height: 12.h),
                              _buildActionButton(
                                context,
                                label: '🎧 Buat Podcast Audio',
                                onPressed: () {
                                  // TODO: arahkan ke halaman Create Podcast Audio
                                },
                              ),
                              SizedBox(height: 12.h),
                              _buildActionButton(
                                context,
                                label: '🎥 Buat Podcast Video',
                                onPressed: () {
                                  // TODO: arahkan ke halaman Create Podcast Video
                                },
                              ),
                              SizedBox(height: 12.h),
                              _buildActionButton(
                                context,
                                label: '👤 Tentang Admin',
                                onPressed: () {
                                  // TODO: arahkan ke halaman Tentang Admin
                                },
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
          ),
          const ProfileBackButton(),
        ],
      ),
    );
  }

  Widget _buildActionButton(
    BuildContext context, {
    required String label,
    required VoidCallback onPressed,
  }) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF8B704E),
        padding: EdgeInsets.symmetric(vertical: 14.h),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14.r),
        ),
      ),
      onPressed: onPressed,
      child: Text(
        label,
        style: TextStyle(
          color: Colors.white,
          fontSize: 15.sp,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
