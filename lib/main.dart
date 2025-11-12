import 'package:flutter/material.dart';
import 'package:fast_cached_network_image/fast_cached_network_image.dart';
import 'package:path_provider/path_provider.dart';
import 'package:flutter/rendering.dart'; // ⬅️ ini biar debugPaint recognized
import 'package:mq_apps/locator.dart';
import 'package:mq_apps/presentation/core/app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // 🔹 pastikan semua debug paint mati
  debugPaintSizeEnabled = false;
  debugPaintBaselinesEnabled = false;
  debugPaintPointersEnabled = false;
  debugPaintLayerBordersEnabled = false;

  // 🔹 init dependency injection
  await initializeDependencies();

  // 🔹 init FastCachedImage (harus sebelum runApp)
  final dir = await getApplicationDocumentsDirectory();
  await FastCachedImageConfig.init(
    subDir: 'fast_cached_images',
    clearCacheAfter: const Duration(days: 30),
  );

  runApp(const MyApp());
}
