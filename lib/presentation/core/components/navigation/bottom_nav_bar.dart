import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mq_apps/application/auth/admin/admin_auth_bloc/me_admin_auth_bloc.dart';
import 'package:mq_apps/domain/core/helper/shared_pref_service.dart';
import 'package:mq_apps/presentation/bookmart/bookmart_screen.dart';
import 'package:mq_apps/presentation/core/components/profile/profile_screen.dart';
import 'package:mq_apps/presentation/discover/discover_screen.dart';
import 'package:mq_apps/presentation/home/home.dart';
import 'package:persistent_bottom_nav_bar/persistent_bottom_nav_bar.dart';

class BottomNavBar extends StatefulWidget {
  const BottomNavBar({super.key});

  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  late final PersistentTabController _controller;
  bool _hideNavBar = false;
  late final List<Widget> _screens;
  late final List<PersistentBottomNavBarItem> _navBarItems;
  int _currentTabIndex = 0;
  String? _token;

  @override
  void initState() {
    super.initState();
    _controller = PersistentTabController(initialIndex: 0);
    _loadToken();
    _fetchProfile();

    _screens = [
      HomeScreen(
        onDrawerChanged: _onDrawerChanged,
        onProfileTapped: _onProfileTapped,
      ),
      const DiscoverScreen(),
      const BookmartScreen(),
      const ProfileScreen(),
    ];

    const mainColor = Color(0xFF8B704E);
    _navBarItems = [
      PersistentBottomNavBarItem(
        icon: const Icon(CupertinoIcons.home),
        title: "Home",
        activeColorPrimary: mainColor,
        inactiveColorPrimary: Colors.white70,
      ),
      PersistentBottomNavBarItem(
        icon: const Icon(CupertinoIcons.heart),
        title: "Discover",
        activeColorPrimary: mainColor,
        inactiveColorPrimary: Colors.white70,
      ),
      PersistentBottomNavBarItem(
        icon: const Icon(CupertinoIcons.bookmark),
        title: "Bookmark",
        activeColorPrimary: mainColor,
        inactiveColorPrimary: Colors.white70,
      ),
      PersistentBottomNavBarItem(
        icon: const Icon(CupertinoIcons.person),
        title: "Profile",
        activeColorPrimary: mainColor,
        inactiveColorPrimary: Colors.white70,
      ),
    ];
  }

  Future<void> _loadToken() async {
    final token = await SharedPrefService.getToken();
    setState(() => _token = token);
  }

  void _fetchProfile() {
    Future.microtask(() {
      context
          .read<MeAdminAuthBloc>()
          .add(const MeAdminAuthEvent.getAdminProfile());
    });
  }

  void _onDrawerChanged(bool isDrawerOpen) {
    if (_hideNavBar != isDrawerOpen) {
      setState(() {
        _hideNavBar = isDrawerOpen;
      });
    }
  }

  void _onProfileTapped() {
    _controller.jumpToTab(3);
    setState(() {
      _currentTabIndex = 3;
    });
  }

  @override
  Widget build(BuildContext context) {
    final scaffoldBgColor = Theme.of(context).scaffoldBackgroundColor;

    return BlocListener<MeAdminAuthBloc, MeAdminAuthState>(
      listener: (context, state) {
        state.maybeWhen(
          loadSuccess: (_) {},
          loadFailure: (_) {},
          orElse: () {},
        );
      },
      child: Scaffold(
        body: PersistentTabView(
          context,
          controller: _controller,
          screens: _screens,
          items: _navBarItems,
          backgroundColor: scaffoldBgColor,
          navBarStyle: NavBarStyle.style3,
          stateManagement: true,
          confineToSafeArea: true,
          hideNavigationBarWhenKeyboardAppears: true,
          handleAndroidBackButtonPress: true,
          resizeToAvoidBottomInset: true,
          padding: EdgeInsets.symmetric(vertical: 10.h),
          navBarHeight: kBottomNavigationBarHeight + 18.h,
          onItemSelected: (index) {
            setState(() {
              _currentTabIndex = index;
            });
          },
          isVisible: !_hideNavBar && _currentTabIndex != 3,
          animationSettings: const NavBarAnimationSettings(
            navBarItemAnimation: ItemAnimationSettings(
              duration: Duration(milliseconds: 150),
              curve: Curves.easeOutCubic,
            ),
            screenTransitionAnimation: ScreenTransitionAnimationSettings(
              animateTabTransition: false,
            ),
          ),
          popBehaviorOnSelectedNavBarItemPress: PopBehavior.once,
        ),
      ),
    );
  }
}
