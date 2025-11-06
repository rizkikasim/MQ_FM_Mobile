import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:mq_apps/application/auth/admin/admin_auth_bloc/me_admin_auth_bloc.dart';
import 'package:mq_apps/presentation/routes/app_router_path.dart';

const List<double> _kGradientStops = [0.0, 0.6];

final EdgeInsets _kHeaderPadding = EdgeInsets.fromLTRB(24.w, 100.h, 24.w, 24.h);
final double _kHeaderHeight = 1.sh * 0.6;
final double _kAvatarRadius = 55.r;
final double _kAvatarPadding = 20.w;
final double _kTitleFontSize = 20.sp;
final double _kTextPadding = 10.h;
final double _kButtonHeight = 32.h;
final double _kButtonWidth = 90.w;
final double _kButtonBorderRadius = 50.r;
final EdgeInsets _kButtonPadding = EdgeInsets.symmetric(horizontal: 22.w);
final Size _kButtonMinSize = Size(_kButtonWidth, _kButtonHeight);
final double _kButtonFontSize = 14.sp;

final TextStyle _kTitleStyle = TextStyle(
  color: Colors.white,
  fontSize: _kTitleFontSize,
  fontWeight: FontWeight.w600,
);
final TextStyle _kButtonTextStyle = TextStyle(
  fontSize: _kButtonFontSize,
  fontWeight: FontWeight.w500,
);

const BorderSide _kButtonSide = BorderSide(color: Colors.white, width: 1.5);
final OutlinedBorder _kButtonShape =
    RoundedRectangleBorder(borderRadius: BorderRadius.circular(_kButtonBorderRadius));

const _kAvatarPlaceholder = AssetImage('assets/images/img_mosque_onboarding.webp');
const _baseUrl = 'https://angella-nevoid-becalmingly.ngrok-free.dev';

class ProfileHeader extends StatelessWidget {
  final Color scaffoldBgColor;
  final Color gradientColor;

  const ProfileHeader({
    super.key,
    required this.scaffoldBgColor,
    required this.gradientColor,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MeAdminAuthBloc, MeAdminAuthState>(
      builder: (context, state) {
        final username = state.maybeWhen(
          loadSuccess: (data) =>
              data.username?.isNotEmpty == true ? data.username! : 'User',
          orElse: () => 'User',
        );

        final role = state.maybeWhen(
          loadSuccess: (data) => data.role?.toLowerCase() ?? '',
          orElse: () => '',
        );

        final displayName = role == 'admin' ? 'Admin $username' : username;

        // ambil URL image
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
          avatarImage = _kAvatarPlaceholder;
        }

        return Column(
          children: [
            Container(
              height: _kHeaderHeight,
              padding: _kHeaderPadding,
              alignment: Alignment.topCenter,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [gradientColor, scaffoldBgColor],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: _kGradientStops,
                ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  CircleAvatar(
                    radius: _kAvatarRadius,
                    backgroundImage: avatarImage,
                    backgroundColor: Colors.grey.shade800,
                  ),
                  SizedBox(width: _kAvatarPadding),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(displayName, style: _kTitleStyle),
                      SizedBox(height: _kTextPadding),
                      SizedBox(
                        height: _kButtonHeight,
                        child: OutlinedButton(
                          onPressed: () => context.push(RoutePaths.editProfile),
                          style: OutlinedButton.styleFrom(
                            side: _kButtonSide,
                            foregroundColor: Colors.white,
                            shape: _kButtonShape,
                            padding: _kButtonPadding,
                            minimumSize: _kButtonMinSize,
                          ),
                          child: Text("Edit", style: _kButtonTextStyle),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 20.h),
          ],
        );
      },
    );
  }
}
