import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../core/validators.dart';
import '../data/buku_service.dart';
import '../models/buku.dart';
import '../widgets/konten_terpusat.dart';

class TambahBukuPage extends StatefulWidget {
  const TambahBukuPage({super.key});

  @override
  State<TambahBukuPage> createState() => _TambahBukuPageState();
}

class _TambahBukuPageState extends State<TambahBukuPage> {
  final _formKey = GlobalKey<FormState>();

  final _judulController = TextEditingController();
  final _penulisController = TextEditingController();
  final _tahunController = TextEditingController();

  String? _kategori = 'Novel';
  bool _tersedia = true;

  final List<String> _daftarKategori = [
    'Novel',
    'Pendidikan',
    'Teknologi',
    'Sejarah',
    'Pengembangan Diri',
    'Komik',
    'Lainnya',
  ];

  void _simpanBuku() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final buku = Buku(
      id: BukuService.idBaru,
      judul: _judulController.text.trim(),
      penulis: _penulisController.text.trim(),
      tahun: int.parse(_tahunController.text),
      kategori: _kategori!,
      tersedia: _tersedia,
    );

    BukuService.tambah(buku);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Buku ${buku.judul} berhasil ditambahkan')),
    );

    context.go('/buku');
  }

  void _resetForm() {
    _formKey.currentState?.reset();

    _judulController.clear();
    _penulisController.clear();
    _tahunController.clear();

    setState(() {
      _kategori = 'Novel';
      _tersedia = true;
    });
  }

  @override
  void dispose() {
    _judulController.dispose();
    _penulisController.dispose();
    _tahunController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return KontenTerpusat(
      lebarMaks: 480,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Tambah Buku',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: _judulController,
                decoration: const InputDecoration(
                  labelText: 'Judul Buku',
                  border: OutlineInputBorder(),
                ),
                validator: (nilai) {
                  final hasil = Validators.wajib(nilai, 'Judul');

                  if (hasil != null) {
                    return hasil;
                  }

                  if (nilai!.trim().length < 3) {
                    return 'Judul minimal 3 karakter';
                  }

                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _penulisController,
                decoration: const InputDecoration(
                  labelText: 'Nama Penulis',
                  border: OutlineInputBorder(),
                ),
                validator: (nilai) {
                  return Validators.wajib(nilai, 'Penulis');
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _tahunController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Tahun Terbit',
                  border: OutlineInputBorder(),
                ),
                validator: Validators.tahun,
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                initialValue: _kategori,
                decoration: const InputDecoration(
                  labelText: 'Kategori',
                  border: OutlineInputBorder(),
                ),
                items: _daftarKategori.map((kategori) {
                  return DropdownMenuItem<String>(
                    value: kategori,
                    child: Text(kategori),
                  );
                }).toList(),
                onChanged: (nilai) {
                  setState(() {
                    _kategori = nilai;
                  });
                },
                validator: (nilai) {
                  return Validators.wajib(nilai, 'Kategori');
                },
              ),
              const SizedBox(height: 8),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Buku tersedia'),
                value: _tersedia,
                onChanged: (nilai) {
                  setState(() {
                    _tersedia = nilai;
                  });
                },
              ),
              const SizedBox(height: 16),
              FilledButton(onPressed: _simpanBuku, child: const Text('Simpan')),
              const SizedBox(height: 8),
              OutlinedButton(onPressed: _resetForm, child: const Text('Reset')),
            ],
          ),
        ),
      ),
    );
  }
}
