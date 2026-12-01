// void main() {
//   String namaProduk = 'Nasi Goreng';
//   String kategori = 'Makanan Berat';
//   double harga = 15000;
//   int stok = 20;
//   bool tersedia = stok > 0;
//   print('Nama: $namaProduk');
//   print('Kategori: $kategori');
//   print('Harga: Rp$harga');
//   print('Stok: $stok');
//   print('Tersedia: $tersedia');
// }

//

void main() {
  final kategoriUnik = <String>{};
  kategoriUnik.add('Makanan Berat');
  kategoriUnik.add('Minuman Dingin');
  kategoriUnik.add('Makanan Berat'); // Duplikat, akan diabaikan

  print(kategoriUnik); // Hanya menghasilkan 2 elemen unik
}
