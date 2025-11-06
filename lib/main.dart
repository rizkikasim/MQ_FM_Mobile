import 'package:flutter/material.dart';
import 'package:mq_apps/locator.dart'; // pastikan ini import file locator kamu
import 'package:mq_apps/presentation/core/app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDependencies();

  runApp(const MyApp());
}
