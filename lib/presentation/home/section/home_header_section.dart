import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mq_apps/application/auth/user/auth_bloc/auth_bloc.dart';
import 'package:mq_apps/presentation/core/shared/header/header.dart';

class HomeHeaderSection extends StatelessWidget {
  final VoidCallback onProfileTap;

  const HomeHeaderSection({
    super.key,
    required this.onProfileTap,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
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
            onProfileTap: onProfileTap,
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
    );
  }
}

void _noop() {}
