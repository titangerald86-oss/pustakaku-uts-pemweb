import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../data/buku_service.dart';
import '../models/buku.dart';
import '../widgets/buku_card.dart';
import '../widgets/konten_terpusat.dart';

class DaftarBukuPage extends StatefulWidget {
  const DaftarBukuPage({super.key});

  @override
  State<DaftarBukuPage> createState() => _DaftarBukuPageState();
}

class _DaftarBukuPageState extends State<DaftarBukuPage> {
  late Future<List<Buku>> futureBuku;

  @override
  void initState() {
    super.initState();
    futureBuku = BukuService.muatBuku();
  }

  void bukaDetail(Buku buku) {
    debugPrint('Buku diklik: ${buku.id} - ${buku.judul}');
    context.go('/buku/${buku.id}');
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Buku>>(
      future: futureBuku,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasError) {
          return const Center(child: Text('Gagal memuat data buku'));
        }

        final daftarBuku = snapshot.data ?? [];

        return KontenTerpusat(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: LayoutBuilder(
              builder: (context, constraints) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Menampilkan ${daftarBuku.length} buku',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Expanded(
                      child: constraints.maxWidth < 600
                          ? ListView.builder(
                              itemCount: daftarBuku.length,
                              itemBuilder: (context, index) {
                                final buku = daftarBuku[index];

                                return BukuCard(
                                  buku: buku,
                                  onTap: () => bukaDetail(buku),
                                );
                              },
                            )
                          : GridView.builder(
                              itemCount: daftarBuku.length,
                              gridDelegate:
                                  const SliverGridDelegateWithMaxCrossAxisExtent(
                                    maxCrossAxisExtent: 400,
                                    mainAxisSpacing: 16,
                                    crossAxisSpacing: 16,
                                    childAspectRatio: 2.5,
                                  ),
                              itemBuilder: (context, index) {
                                final buku = daftarBuku[index];

                                return BukuCard(
                                  buku: buku,
                                  onTap: () => bukaDetail(buku),
                                );
                              },
                            ),
                    ),
                  ],
                );
              },
            ),
          ),
        );
      },
    );
  }
}
