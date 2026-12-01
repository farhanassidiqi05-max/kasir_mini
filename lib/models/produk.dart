class Produk {
  final String kode;
  String nama;
  String kategori;
  double harga;
  int stok;
  bool tersedia;

  // --- CONSTRUCTOR (Pertemuan 2) ---

  // Constructor utama (tersedia dihitung otomatis via initializer list)
  Produk(this.kode, this.nama, this.kategori, this.harga, this.stok)
      : tersedia = stok > 0;

  // Named constructor: untuk produk baru yang stoknya belum diisi (stok = 0)
  Produk.baru(String kode, String nama, String kategori, double harga)
      : this(kode, nama, kategori, harga, 0);

  // Named constructor: untuk produk yang langsung didaftarkan dengan stok awal
  Produk.restok(
      String kode,
      String nama,
      String kategori,
      double harga,
      int stokAwal,
      ) : this(kode, nama, kategori, harga, stokAwal);


  // --- METHOD FLEKSIBEL (Pertemuan 3) ---

  // 1. Positional biasa: parameter wajib, urutan penting
  String tampilkanInfo(String prefix) =>
      '$prefix$nama Rp${harga.toStringAsFixed(0)}';

  // 2. Optional positional: catatan boleh diisi, boleh tidak (diapit [])
  void tambahStok(int jumlah, [String? catatan]) {
    stok += jumlah;
    tersedia = stok > 0;
    if (catatan != null) print('Catatan restok: $catatan');
  }

  // 3. Named wajib: persen HARUS diisi lewat nama parameternya, alasan opsional
  void aturDiskon({required double persen, String? alasan}) {
    final potongan = harga * persen / 100;
    harga -= potongan;
    print('Diskon $persen% diterapkan${alasan != null ? ' ($alasan)' : ''}');
  }

  // 4. Optional named dengan default value: includeDiskon boleh diabaikan
  String cetakStruk({bool includeDiskon = false}) {
    final buffer = StringBuffer()
      ..writeln('$nama ($kategori)')
      ..writeln('Harga: Rp${harga.toStringAsFixed(0)}')
      ..writeln('Stok tersisa: $stok');
    return buffer.toString();
  }
}