class Validators {
  static String? wajib(String? nilai, [String label = 'Bagian ini']) {
    if (nilai == null || nilai.trim().isEmpty) {
      return '$label wajib diisi';
    }

    return null;
  }

  static String? tahun(String? nilai) {
    if (nilai == null || nilai.trim().isEmpty) {
      return 'Tahun wajib diisi';
    }

    final angka = int.tryParse(nilai);

    if (angka == null || angka < 1900 || angka > DateTime.now().year) {
      return 'Masukkan tahun yang valid';
    }

    return null;
  }
}

String? validasiWajib(String? nilai) {
  return Validators.wajib(nilai);
}

String? validasiTahun(String? nilai) {
  return Validators.tahun(nilai);
}
