import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:pull_to_refresh_flutter3/pull_to_refresh_flutter3.dart';

import 'package:mq_apps/application/auth/user/auth_bloc/auth_bloc.dart';
import 'package:mq_apps/application/podcast/audio/audio_podcast_bloc/audio_podcast_bloc.dart';
import 'package:mq_apps/presentation/core/components/category/category_chip.dart';
import 'package:mq_apps/presentation/core/shared/header/header.dart';
import 'package:mq_apps/presentation/home/recent_player.dart';
import 'package:mq_apps/presentation/home/speed_dial.dart';

class HomePage extends StatefulWidget {
  final VoidCallback onProfileTap;

  const HomePage({super.key, required this.onProfileTap});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with AutomaticKeepAliveClientMixin {
  final RefreshController _refreshController = RefreshController();
  bool _hasFetchedOnce = false;

  @override
  void initState() {
    super.initState();

    // 🔹 Tambahkan sedikit delay agar Dio sudah siap setelah login
    Future.delayed(const Duration(milliseconds: 500), () {
      if (!_hasFetchedOnce) {
        _hasFetchedOnce = true;
        _fetchInitialData();
      }
    });
  }

  void _fetchInitialData() {
    // ✅ Fetch data user + audio hanya setelah token siap
    context.read<AuthBloc>().add(const AuthEvent.me());
    context.read<AudioPodcastBloc>().add(const AudioPodcastEvent.fetchAll());
  }

  @override
  bool get wantKeepAlive => true;

  Future<void> _onRefresh() async {
    final completer = Completer<void>();

    context.read<AuthBloc>().add(const AuthEvent.reset());

    final sub = context.read<AuthBloc>().stream.listen((state) {
      state.maybeWhen(
        loadSuccess: (_) => completer.complete(),
        loadFailure: (_) => completer.complete(),
        unauthenticated: () => completer.complete(),
        orElse: () {},
      );
    });

    _fetchInitialData();

    await completer.future;
    await sub.cancel();

    _refreshController.refreshCompleted();
  }

  @override
  void dispose() {
    _refreshController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        state.maybeWhen(
          unauthenticated: () {
            // 🔥 Kalo token invalid → langsung arahkan ke login
            context.go('/login');
          },
          loadSuccess: (_) {
            // 🔹 Kalo user udah terautentikasi, baru fetch audio
            context
                .read<AudioPodcastBloc>()
                .add(const AudioPodcastEvent.fetchAll());
          },
          orElse: () {},
        );
      },
      child: SafeArea(
        bottom: false,
        child: Column(
          children: [
            // 🔹 Header dinamis sesuai state user
            BlocBuilder<AuthBloc, AuthState>(
              builder: (context, state) {
                return state.maybeWhen(
                  initial: () => const Header(
                    onProfileTap: _noop,
                    isLoading: true,
                  ),
                  loadInProgress: () => const Header(
                    onProfileTap: _noop,
                    isLoading: true,
                  ),
                  loadSuccess: (user) => Header(
                    onProfileTap: widget.onProfileTap,
                    username: user.data?.username,
                    email: user.data?.email,
                    initial: user.data?.profileTheme?.initial,
                    primary: user.data?.profileTheme?.primaryColor,
                    textColor: user.data?.profileTheme?.textColor,
                    profileImage: user.data?.profileImage,
                    isLoading: false,
                  ),
                  loadFailure: (_) => const Header(
                    onProfileTap: _noop,
                    isLoading: false,
                  ),
                  unauthenticated: () => const Header(
                    onProfileTap: _noop,
                    isLoading: false,
                  ),
                  orElse: () => const Header(
                    onProfileTap: _noop,
                    isLoading: true,
                  ),
                );
              },
            ),

            // 🔹 Body scrollable dengan refresh
            Expanded(
              child: SmartRefresher(
                controller: _refreshController,
                enablePullDown: true,
                header: const WaterDropMaterialHeader(
                  backgroundColor: Color(0xFF1C1C1C),
                  color: Colors.white,
                  distance: 40.0,
                ),
                onRefresh: _onRefresh,
                child: ListView(
                  physics: const BouncingScrollPhysics(),
                  padding: EdgeInsets.only(top: 10.h),
                  children: [
                    CategoryChipList(),
                    SizedBox(height: 16.h),
                    const RepaintBoundary(child: RecentPlayer()),
                    SizedBox(height: 24.h),
                    const RepaintBoundary(child: SpeedDialSection()),
                    SizedBox(height: 14.h),
                    SizedBox(height: 140.h),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

void _noop() {}
