import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../data/buku_service.dart';
import '../widgets/kartu_statistik.dart';
import '../widgets/buku_card.dart';

class BerandaPage extends StatelessWidget {
  const BerandaPage({super.key});

  @override
  Widget build(BuildContext context) {
    final daftarBuku = BukuService.semua;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 200,
            width: double.infinity,
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 1, 7, 13),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Stack(
              children: [
                const Positioned(
                  left: 20,
                  bottom: 25,
                  child: Text(
                    'Selamat Datang\nDi PustakaKu!',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Positioned(
                  right: 20,
                  top: 45,
                  child: Icon(
                    Icons.menu_book,
                    size: 100,
                    color: Colors.white.withValues(alpha: 0.8),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: KartuStatistik(
                  ikon: Icons.menu_book,
                  angka: daftarBuku.length,
                  label: 'Total Buku',
                ),
              ),
              Expanded(
                child: KartuStatistik(
                  ikon: Icons.check_circle,
                  angka: BukuService.jumlahTersedia,
                  label: 'Tersedia',
                ),
              ),
              Expanded(
                child: KartuStatistik(
                  ikon: Icons.bookmark,
                  angka: BukuService.jumlahDipinjam,
                  label: 'Dipinjam',
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          const Text(
            'Koleksi Terbaru',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          ...daftarBuku
              .take(3)
              .map(
                (buku) => BukuCard(
                  buku: buku,
                  onTap: () {
                    context.push('/buku/${buku.id}');
                  },
                ),
              ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () {
                context.go('/buku');
              },
              icon: const Icon(Icons.library_books),
              label: const Text('Lihat Semua Buku'),
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () {
                context.go('/tambah');
              },
              icon: const Icon(Icons.add),
              label: const Text('Tambah Buku'),
            ),
          ),
        ],
      ),
    );
  }
}
