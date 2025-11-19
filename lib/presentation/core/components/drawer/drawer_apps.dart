import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:mq_apps/domain/core/helper/preference_helper.dart';
import 'package:mq_apps/application/auth/user/auth_bloc/auth_bloc.dart';
import 'package:mq_apps/application/auth/user/logout_auth_bloc/logout_auth_bloc.dart';

import 'package:mq_apps/presentation/core/components/drawer/part/_drawer_divider.dart';
import 'package:mq_apps/presentation/core/components/drawer/part/_drawer_header.dart';
import 'package:mq_apps/presentation/core/components/drawer/part/_drawer_item.dart';
import 'package:mq_apps/presentation/core/components/drawer/part/_logout_menu.dart';

class DrawerApps extends StatefulWidget {
  final double width;

  const DrawerApps({
    super.key,
    required this.width,
  });

  @override
  State<DrawerApps> createState() => _DrawerAppsState();
}

class _DrawerAppsState extends State<DrawerApps> {
  Color _parseColor(String? hex) {
    if (hex == null || hex.isEmpty) return Colors.white;
    final buffer = StringBuffer();
    if (hex.length == 6 || hex.length == 7) buffer.write('ff');
    buffer.write(hex.replaceFirst('#', ''));
    return Color(int.parse(buffer.toString(), radix: 16));
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<LogoutAuthBloc, LogoutAuthState>(
      listener: (context, state) async {
        state.whenOrNull(
          loadSuccess: (_) async {
            await clearPreferences();
            if (context.mounted) context.go('/login');
          },
          loadFailure: (f) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Error: ${f.message}')),
            );
          },
        );
      },
      builder: (context, state) {
        final isLoading = state.maybeWhen(
          loadInProgress: () => true,
          orElse: () => false,
        );

        return Container(
          width: widget.width,
          color: const Color(0xFF121212),
          padding: EdgeInsets.fromLTRB(24.w, 80.h, 24.w, 48.h),
          child: DefaultTextStyle(
            style: TextStyle(
              color: Colors.white,
              decoration: TextDecoration.none,
              fontSize: 16.sp,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                BlocBuilder<AuthBloc, AuthState>(
                  builder: (context, authState) {
                    return authState.maybeWhen(
                      loadSuccess: (user) {
                        final theme = user.data?.profileTheme;

                        return DrawerHeaderSection(
                          initial: theme?.initial ?? '?',
                          username: user.data?.username ?? '-',
                          email: user.data?.email ?? '-',
                          primaryColor: _parseColor(theme?.primaryColor),
                          textColor: _parseColor(theme?.textColor),

                          /// 🔥 URL lengkap untuk Drawer
                          imageUrl: user.data?.profileImage?.isNotEmpty == true
                              ? "https://angella-nevoid-becalmingly.ngrok-free.dev/${user.data!.profileImage!}"
                              : null,

                          /// ⬅️ Fix baru: kirim relative path agar halaman profile bisa build URL-nya
                          profileImagePath: user.data?.profileImage,
                        );
                      },
                      orElse: () => const DrawerHeaderSection(
                        initial: '?',
                        username: '-',
                        email: '-',
                        primaryColor: Colors.white24,
                        textColor: Colors.white,
                        imageUrl: null,
                      ),
                    );
                  },
                ),

                SizedBox(height: 32.h),
                const DrawerDivider(),
                SizedBox(height: 32.h),

                DrawerItem(icon: Icons.home_rounded, label: "Home"),
                DrawerItem(icon: Icons.queue_music_rounded, label: "My Playlist"),
                DrawerItem(icon: Icons.favorite_rounded, label: "Favorites"),
                DrawerItem(icon: Icons.settings_rounded, label: "Settings"),

                LogoutMenu(isLoading: isLoading),
                const Spacer(),

                Text(
                  "v1.0.0",
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 13.sp,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
