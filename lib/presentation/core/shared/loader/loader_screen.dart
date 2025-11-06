import 'dart:async';
import 'package:flutter/material.dart';
import 'package:mq_apps/presentation/core/components/navigation/bottom_nav_bar.dart';

class LoaderScreen extends StatefulWidget {
  const LoaderScreen({super.key});

  @override
  State<LoaderScreen> createState() => _LoaderScreenState();
}

class _LoaderScreenState extends State<LoaderScreen> {
  @override
  void initState() {
    super.initState();
    _initApp();
  }

  Future<void> _initApp() async {
    // simulasi loading kecil biar transisi halus
    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;

    // langsung masuk ke BottomNavBar
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => const BottomNavBar(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Color(0xFF101010),
      body: Center(
        child: CircularProgressIndicator(color: Colors.white),
      ),
    );
  }
}
