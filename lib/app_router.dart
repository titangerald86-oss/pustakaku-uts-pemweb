import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import 'data/buku_service.dart';
import 'pages/beranda_page.dart';
import 'pages/daftar_buku_page.dart';
import 'pages/tambah_buku_page.dart';
import 'pages/detail_buku_page.dart';
import 'widgets/main_layout.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    ShellRoute(
      builder: (context, state, child) {
        return MainLayout(child: child);
      },
      routes: [
        GoRoute(path: '/', builder: (context, state) => const BerandaPage()),
        GoRoute(
          path: '/buku',
          builder: (context, state) => const DaftarBukuPage(),
        ),
        GoRoute(
          path: '/tambah',
          builder: (context, state) => const TambahBukuPage(),
        ),
        GoRoute(
          path: '/buku/:id',
          builder: (context, state) {
            final idText = state.pathParameters['id'] ?? '';

            if (!RegExp(r'^[0-9]+$').hasMatch(idText)) {
              return const Halaman404();
            }

            final id = int.parse(idText);
            final buku = BukuService.cariById(id);

            if (buku == null) {
              return const Center(
                child: Text(
                  'Buku tidak ditemukan',
                  style: TextStyle(fontSize: 20),
                ),
              );
            }

            return DetailBukuPage(buku: buku);
          },
        ),
      ],
    ),
  ],
  errorBuilder: (context, state) => const Halaman404(),
);

class Halaman404 extends StatelessWidget {
  const Halaman404({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Halaman Tidak Ditemukan')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              '404\nHalaman yang kamu cari tidak ditemukan.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 20),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => context.go('/'),
              child: const Text('Kembali ke Beranda'),
            ),
          ],
        ),
      ),
    );
  }
}
