import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mq_apps/application/auth/admin/admin_auth_bloc/me_admin_auth_bloc.dart';
import 'package:mq_apps/domain/core/constant/preference_constants.dart';
import 'package:mq_apps/domain/core/helper/preference_helper.dart';
import 'package:shimmer/shimmer.dart';

const _baseUrl = 'https://angella-nevoid-becalmingly.ngrok-free.dev';
const kAvatarPlaceholder =
    AssetImage('assets/images/img_mosque_onboarding.webp');

final EdgeInsets kHeaderPadding = EdgeInsets.fromLTRB(20.w, 60.h, 20.w, 24.h);
final double kAvatarRadius = 30.r;
final double kHeaderSizedBoxWidth = 16.w;
final double kHeaderSizedBoxHeight = 4.h;

final TextStyle kNameStyle = TextStyle(
  color: Colors.white,
  fontSize: 18.sp,
  fontWeight: FontWeight.bold,
);

final TextStyle kProfileStyle = TextStyle(
  color: Colors.white.withOpacity(0.8),
  fontSize: 14.sp,
);

class DrawerHeaderComponent extends StatefulWidget {
  final VoidCallback onTap;
  const DrawerHeaderComponent({super.key, required this.onTap});

  @override
  State<DrawerHeaderComponent> createState() => _DrawerHeaderComponentState();
}

class _DrawerHeaderComponentState extends State<DrawerHeaderComponent> {
  String? _cachedUsername;
  String? _cachedImage;

  @override
  void initState() {
    super.initState();
    _loadCachedUser();
context
    .read<MeAdminAuthBloc>()
    .add(const MeAdminAuthEvent.getAdminProfile());

  }

  Future<void> _loadCachedUser() async {
final cached = await getStringFromPreference(
  key: PreferenceConstants.adminProfile,
);

    if (cached != null && cached.isNotEmpty) {
      try {
        final decoded = json.decode(cached);
        if (decoded is Map<String, dynamic>) {
          setState(() {
            _cachedUsername = decoded['username'] ?? 'User';
            _cachedImage = decoded['profile_image'];
          });
        }
      } catch (e) {
        debugPrint("⚠️ Gagal decode cache user: $e");
      }
    }
  }

  Future<void> _saveUserToCache(String username, String? image) async {
    final data = {'username': username, 'profile_image': image};
await addStringToPreference(
  key: PreferenceConstants.adminProfile,
  value: json.encode(data),
);

  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<MeAdminAuthBloc, MeAdminAuthState>(
      listener: (context, state) async {
        await state.maybeWhen(
          loadSuccess: (data) async {
            final username = data.username ?? 'User';
            final image = data.profileImage;
            await _saveUserToCache(username, image);
            if (mounted) {
              setState(() {
                _cachedUsername = username;
                _cachedImage = image;
              });
            }
          },
          orElse: () async {},
        );
      },
      builder: (context, state) {
        final isLoading = state.maybeWhen(
          loadInProgress: () => true,
          orElse: () => false,
        );

        if (isLoading && _cachedUsername == null) {
          return const _ShimmerDrawerHeader();
        }

        final username = _cachedUsername ??
            state.maybeWhen(
              loadSuccess: (data) => data.username ?? 'User',
              orElse: () => 'User',
            );

        final imageUrl = _cachedImage ??
            state.maybeWhen(
              loadSuccess: (data) => data.profileImage,
              orElse: () => null,
            );

        ImageProvider avatarImage;
        if (imageUrl != null && imageUrl.isNotEmpty) {
          final fullUrl = imageUrl.startsWith('http')
              ? imageUrl
              : '$_baseUrl${imageUrl.startsWith('/') ? '' : '/'}$imageUrl';
          avatarImage = NetworkImage(fullUrl);
        } else {
          avatarImage = kAvatarPlaceholder;
        }

        return InkWell(
          onTap: () {
            Navigator.pop(context);
            widget.onTap();
          },
          child: Container(
            padding: kHeaderPadding,
            child: Row(
              children: [
                CircleAvatar(
                  radius: kAvatarRadius,
                  backgroundImage: avatarImage,
                  backgroundColor: Colors.grey.shade800,
                  onBackgroundImageError: (_, __) {},
                ),
                SizedBox(width: kHeaderSizedBoxWidth),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(username?? 'user', style: kNameStyle),
                    SizedBox(height: kHeaderSizedBoxHeight),
                    Text("View Profile", style: kProfileStyle),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

// 🔹 shimmer buat drawer header
class _ShimmerDrawerHeader extends StatelessWidget {
  const _ShimmerDrawerHeader();

  @override
  Widget build(BuildContext context) {
    final shimmerBase = Colors.grey[850]!;
    final shimmerHighlight = Colors.grey[700]!;

    return Shimmer.fromColors(
      baseColor: shimmerBase,
      highlightColor: shimmerHighlight,
      child: Container(
        padding: kHeaderPadding,
        child: Row(
          children: [
            Container(
              width: kAvatarRadius * 2,
              height: kAvatarRadius * 2,
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
            ),
            SizedBox(width: kHeaderSizedBoxWidth),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 100.w,
                  height: 16.h,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(4.r),
                  ),
                ),
                SizedBox(height: 8.h),
                Container(
                  width: 70.w,
                  height: 14.h,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(4.r),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
