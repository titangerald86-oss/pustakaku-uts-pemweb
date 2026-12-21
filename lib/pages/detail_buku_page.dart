import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../models/buku.dart';

class DetailBukuPage extends StatelessWidget {
  final Buku buku;

  const DetailBukuPage({super.key, required this.buku});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 600),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Detail Buku',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    buku.judul,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text('Penulis: ${buku.penulis}'),
                  const SizedBox(height: 12),
                  Text('Tahun Terbit: ${buku.tahun}'),
                  const SizedBox(height: 12),
                  Text('Kategori: ${buku.kategori}'),
                  const SizedBox(height: 16),
                  Chip(
                    label: Text(buku.tersedia ? 'Tersedia' : 'Dipinjam'),
                    backgroundColor: buku.tersedia
                        ? Colors.green.shade100
                        : Colors.red.shade100,
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: () {
                        context.go('/buku');
                      },
                      child: const Text('Kembali ke daftar'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
