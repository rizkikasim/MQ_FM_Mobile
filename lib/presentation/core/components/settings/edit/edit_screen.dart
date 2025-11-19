import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:mq_apps/application/auth/user/auth_bloc/auth_bloc.dart';
import 'package:mq_apps/application/auth/user/update_auth_bloc/update_auth_bloc.dart';

import 'package:mq_apps/presentation/core/components/settings/edit/part/_edit_header.dart';
import 'package:mq_apps/presentation/core/components/settings/edit/part/_edit_input.dart';
import 'package:mq_apps/presentation/core/components/settings/edit/part/_edit_label.dart';

class EditScreen extends StatefulWidget {
  const EditScreen({super.key});

  @override
  State<EditScreen> createState() => _EditScreenState();
}

class _EditScreenState extends State<EditScreen> {
  static const String _kBaseUrl =
      'https://angella-nevoid-becalmingly.ngrok-free.dev';

  final TextEditingController usernameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  File? _pickedImage;

  @override
  void dispose() {
    usernameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  /// 🔥 Submit update profil
  void _onSubmit(BuildContext context, String initial, Color primary, Color text) {
    context.read<UpdateAuthBloc>().add(
          UpdateAuthEvent.update(
            username: usernameController.text,
            email: emailController.text,
            phone: phoneController.text,
            password: passwordController.text,
            initial: _pickedImage != null ? '' : initial,
            primaryColor: primary.value.toRadixString(16),
            backgroundTop: null,
            backgroundDown: null,
            textColor: text.value.toRadixString(16),
            profileImage: _pickedImage,
          ),
        );
  }

  Color _safeHexToColor(String? hex, {Color fallback = Colors.white}) {
    if (hex == null) return fallback;
    final raw = hex.replaceAll('#', '').trim();
    if (raw.isEmpty) return fallback;
    try {
      final buf = StringBuffer();
      if (raw.length == 6) buf.write('ff');
      buf.write(raw);
      return Color(int.parse(buf.toString(), radix: 16));
    } catch (_) {
      return fallback;
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<UpdateAuthBloc, UpdateAuthState>(
      listener: (context, state) {
        state.whenOrNull(
          loadSuccess: (_) async {
            // 🟢 Refresh data user global biar sinkron di Drawer & Profile
            context.read<AuthBloc>().add(const AuthEvent.me());

            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Profil berhasil diperbarui")),
            );
            Navigator.pop(context);
          },
          loadFailure: (f) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(f.message ?? "Gagal update profil")),
            );
          },
        );
      },
      builder: (context, updateState) {
        final isLoading = updateState.maybeWhen(
          loadInProgress: () => true,
          orElse: () => false,
        );

        return Scaffold(
          body: SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
              child: BlocBuilder<AuthBloc, AuthState>(
                builder: (context, authState) {
                  return authState.maybeWhen(
                    loadSuccess: (user) {
                      final theme = user.data?.profileTheme;
                      final imageUrl = user.data?.profileImage?.isNotEmpty == true
                          ? '$_kBaseUrl/${user.data!.profileImage!}'
                          : null;

                      final initial = theme?.initial ?? '?';
                      final primary = _safeHexToColor(
                        theme?.primaryColor,
                        fallback: Colors.white24,
                      );
                      final text = _safeHexToColor(
                        theme?.textColor,
                        fallback: Colors.white,
                      );

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 24.h),

                          /// Avatar tetap dari AuthBloc
                          EditHeader(
                            initial: _pickedImage == null ? initial : '',
                            bgColor: primary,
                            textColor: text,
                            imageFile: _pickedImage,
                            imageUrl: _pickedImage == null ? imageUrl : null,
                            onImagePicked: (file) {
                              setState(() => _pickedImage = file);
                            },
                          ),

                          SizedBox(height: 40.h),
                          EditLabel("Username"),
                          EditInput(
                            controller: usernameController,
                            placeholder: "Example",
                          ),
                          SizedBox(height: 18.h),
                          EditLabel("Email"),
                          EditInput(
                            controller: emailController,
                            placeholder: "example@gmail.com",
                          ),
                          SizedBox(height: 18.h),
                          EditLabel("Phone"),
                          EditInput(
                            controller: phoneController,
                            placeholder: "08123456789",
                          ),
                          SizedBox(height: 18.h),
                          EditLabel("Password"),
                          EditInput(
                            controller: passwordController,
                            placeholder: "Example123",
                            obscure: true,
                          ),
                          SizedBox(height: 32.h),

                          SizedBox(
                            width: double.infinity,
                            height: 52.h,
                            child: ElevatedButton(
                              onPressed: isLoading
                                  ? null
                                  : () => _onSubmit(context, initial, primary, text),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFFFF7A00),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(28.r),
                                ),
                              ),
                              child: isLoading
                                  ? SizedBox(
                                      height: 22.r,
                                      width: 22.r,
                                      child: const CircularProgressIndicator(
                                        color: Colors.white,
                                        strokeWidth: 2,
                                      ),
                                    )
                                  : Text(
                                      "Simpan Perubahan",
                                      style: TextStyle(
                                        fontSize: 16.sp,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.white,
                                      ),
                                    ),
                            ),
                          ),
                          SizedBox(height: 32.h),
                        ],
                      );
                    },
                    orElse: () => const Center(
                      child: CircularProgressIndicator(),
                    ),
                  );
                },
              ),
            ),
          ),
        );
      },
    );
  }
}
