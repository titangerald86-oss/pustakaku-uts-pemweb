import 'package:material_ui/material_ui.dart';
import 'package:flutter_web_plugins/url_strategy.dart';

import 'app_router.dart';
import 'data/buku_service.dart';

void main() {
  usePathUrlStrategy();

  debugPrint('================================');
  debugPrint('       DATA BUKU PUSTAKAKU');
  debugPrint('================================');

  for (final buku in BukuService.semua) {
    debugPrint(
      'ID: ${buku.id} | '
      'Judul: ${buku.judul} | '
      'Penulis: ${buku.penulis} | '
      'Tahun: ${buku.tahun} | '
      'Kategori: ${buku.kategori}',
    );
  }

  debugPrint('================================');
  debugPrint('Total buku: ${BukuService.semua.length}');
  debugPrint('================================');

  runApp(const PustakaKuApp());
}

class PustakaKuApp extends StatelessWidget {
  const PustakaKuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'PustakaKu',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      routerConfig: appRouter,
    );
  }
}
