import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mq_apps/presentation/core/components/drawer/drawer_header_component.dart';
import 'package:mq_apps/presentation/core/components/drawer/logout_dialog_component.dart';

final double kDrawerWidth = ScreenUtil().screenWidth * 0.78;
final double kIconSize = 24.sp;

final TextStyle kListItemStyle = TextStyle(
  color: Colors.white.withOpacity(0.9),
  fontSize: 15.sp,
);

class AppDrawer extends StatelessWidget {
  final VoidCallback onProfileTapped;

  const AppDrawer({
    super.key,
    required this.onProfileTapped,
  });

  @override
  Widget build(BuildContext context) {
    final drawerBackgroundColor = Theme.of(context).scaffoldBackgroundColor;

    return Drawer(
      backgroundColor: drawerBackgroundColor,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      width: kDrawerWidth,
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeaderComponent(onTap: onProfileTapped),
          const Divider(height: 1, thickness: 1, color: Colors.white24),

          ListTile(
            leading:
                Icon(Icons.info_outline, color: Colors.white70, size: kIconSize),
            title: Text('Tentang Kami', style: kListItemStyle),
            onTap: () => Navigator.pop(context),
          ),

          ListTile(
            leading: Icon(Icons.settings_outlined,
                color: Colors.white70, size: kIconSize),
            title: Text('Pengaturan', style: kListItemStyle),
            onTap: () => Navigator.pop(context),
          ),

          // 🔹 Logout dengan Bloc di komponen terpisah
          LogoutDialogComponent(iconSize: kIconSize, style: kListItemStyle),
        ],
      ),
    );
  }
}
