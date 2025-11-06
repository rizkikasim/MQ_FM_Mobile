import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mq_apps/application/auth/admin/admin_auth_bloc/me_admin_auth_bloc.dart';
import 'package:shimmer/shimmer.dart';

final _kGreetingTextStyle = TextStyle(
  color: Colors.white.withOpacity(0.7),
  fontSize: 18.sp,
  fontWeight: FontWeight.w400,
);

const kAvatarPlaceholder =
    AssetImage('assets/images/img_mosque_onboarding.webp');

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  static const String _baseUrl =
      'https://angella-nevoid-becalmingly.ngrok-free.dev'; // ✅ domain lo

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 24.w, right: 16.w, top: 48.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // 🔹 Greeting Section
          BlocBuilder<MeAdminAuthBloc, MeAdminAuthState>(
            builder: (context, state) {
              final isLoading = state.maybeWhen(
                loadInProgress: () => true,
                orElse: () => false,
              );

              if (isLoading) {
                return _ShimmerLine(width: 160.w, height: 20.h);
              }

              final greeting = state.maybeWhen(
                loadSuccess: (data) {
                  final username = data.username?.isNotEmpty == true
                      ? data.username!
                      : 'User';
                  final isAdmin =
                      (data.role?.toLowerCase() ?? '') == 'admin';
                  return isAdmin
                      ? 'Hello Admin $username 👋'
                      : 'Hello $username 👋';
                },
                orElse: () => 'Hello User 👋',
              );

              return Text(greeting, style: _kGreetingTextStyle);
            },
          ),

          // 🔹 Avatar Section
          BlocBuilder<MeAdminAuthBloc, MeAdminAuthState>(
            builder: (context, state) {
              final isLoading = state.maybeWhen(
                loadInProgress: () => true,
                orElse: () => false,
              );

              if (isLoading) {
                return const _ShimmerCircle(size: 44);
              }

              String? imageUrl;
              state.maybeWhen(
                loadSuccess: (data) {
                  imageUrl = data.profileImage;
                },
                orElse: () {},
              );

              ImageProvider avatarImage;
              if (imageUrl != null && imageUrl!.isNotEmpty) {
                final fullUrl = imageUrl!.startsWith('http')
                    ? imageUrl!
                    : '$_baseUrl${imageUrl!.startsWith('/') ? '' : '/'}$imageUrl';
                avatarImage = NetworkImage(fullUrl);
              } else {
                avatarImage = kAvatarPlaceholder;
              }

              return GestureDetector(
                onTap: () => Scaffold.of(context).openDrawer(),
                child: CircleAvatar(
                  radius: 22.r,
                  backgroundImage: avatarImage,
                  backgroundColor: Colors.grey.shade800,
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

// 🔹 shimmer garis (untuk greeting)
class _ShimmerLine extends StatelessWidget {
  final double width;
  final double height;
  const _ShimmerLine({required this.width, required this.height});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[850]!,
      highlightColor: Colors.grey[700]!,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(4.r),
        ),
      ),
    );
  }
}

// 🔹 shimmer lingkaran (untuk avatar)
class _ShimmerCircle extends StatelessWidget {
  final double size;
  const _ShimmerCircle({required this.size});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[850]!,
      highlightColor: Colors.grey[700]!,
      child: Container(
        width: size,
        height: size,
        decoration: const BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
        ),
      ),
    );
  }
}
