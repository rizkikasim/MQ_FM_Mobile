import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mq_apps/application/auth/admin/logout_admin_auth.bloc/logout_admin_auth_bloc.dart';
import 'package:mq_apps/domain/core/constant/preference_constants.dart';
import 'package:mq_apps/domain/core/helper/preference_helper.dart';
import 'package:mq_apps/presentation/routes/app_router.dart';
import 'package:mq_apps/presentation/routes/app_router_path.dart';

class LogoutDialogComponent extends StatelessWidget {
  final double iconSize;
  final TextStyle style;

  const LogoutDialogComponent({
    super.key,
    required this.iconSize,
    required this.style,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(Icons.logout, color: Colors.white70, size: iconSize),
      title: Text('Logout', style: style),
      onTap: () {
        showDialog(
          context: context,
          builder: (BuildContext dialogContext) {
            return BlocProvider.value(
              value: context.read<LogoutAdminAuthBloc>(),
              child: BlocConsumer<LogoutAdminAuthBloc, LogoutAdminAuthState>(
                listener: (context, state) async {
                  await state.maybeWhen(
                    loadSuccess: (data) async {
                      await removePreference(
                        key: PreferenceConstants.accessToken,
                      );
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            data.message ?? 'Berhasil logout',
                            style: const TextStyle(color: Colors.white),
                          ),
                          backgroundColor: Colors.green,
                        ),
                      );
                      await Future.delayed(
                          const Duration(milliseconds: 400));
                      if (context.mounted) {
                        appRouter.router.go(RoutePaths.login);
                      }
                    },
                    loadFailure: (failure) async {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            failure.message ?? 'Gagal logout',
                            style: const TextStyle(color: Colors.white),
                          ),
                          backgroundColor: Colors.redAccent,
                        ),
                      );
                    },
                    orElse: () async {},
                  );
                },
                builder: (context, state) {
                  final isLoading = state.maybeWhen(
                    loadInProgress: () => true,
                    orElse: () => false,
                  );

                  return AlertDialog(
                    backgroundColor: const Color(0xFF1E1E1E),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16.r),
                    ),
                    title: const Text(
                      'Konfirmasi Logout',
                      style: TextStyle(color: Colors.white),
                    ),
                    content: const Text(
                      'Apakah Anda yakin ingin keluar?',
                      style: TextStyle(color: Colors.white70),
                    ),
                    actions: [
                      TextButton(
                        onPressed: isLoading
                            ? null
                            : () => Navigator.of(dialogContext).pop(),
                        child: const Text(
                          'Batal',
                          style: TextStyle(color: Colors.white70),
                        ),
                      ),
                      TextButton(
                        onPressed: isLoading
                            ? null
                            : () async {
                                final token = await getStringFromPreference(
                                  key: PreferenceConstants.accessToken,
                                );
                                if (token == null || token.isEmpty) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text('Token tidak ditemukan'),
                                    ),
                                  );
                                  return;
                                }
                                context.read<LogoutAdminAuthBloc>().add(
                                      LogoutAdminAuthEvent.logoutAdmin(
                                        token: token,
                                      ),
                                    );
                              },
                        child: Text(
                          isLoading ? 'Loading...' : 'Logout',
                          style: const TextStyle(color: Colors.redAccent),
                        ),
                      ),
                    ],
                  );
                },
              ),
            );
          },
        );
      },
    );
  }
}
