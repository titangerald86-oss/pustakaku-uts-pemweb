import 'package:material_ui/material_ui.dart';

import '../models/buku.dart';
import 'tombol_favorit.dart';

class BukuCard extends StatelessWidget {
  final Buku buku;
  final VoidCallback? onTap;

  const BukuCard({super.key, required this.buku, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              CircleAvatar(child: Text(buku.judul[0])),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      buku.judul,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text('${buku.penulis} · ${buku.tahun}'),
                    Chip(
                      label: Text(buku.status),
                      backgroundColor: buku.tersedia
                          ? Colors.green.shade100
                          : Colors.orange.shade100,
                    ),
                  ],
                ),
              ),
              const TombolFavorit(),
            ],
          ),
        ),
      ),
    );
  }
}
