void main() {
  sapa('oLivya');

  int hasilTambah = tambah(10, 5);
  int hasilKali = kali(10, 5);

  print('Hasil penjumlahan: $hasilTambah');
  print('Hasil perkalian: $hasilKali');

  double luas = hitungLuasPersegiPanjang(
    panjang: 10,
    lebar: 5,
  );

  print('Luas persegi panjang: $luas');
}

void sapa(String nama) {
  print('Halo, $nama! Selamat belajar Dart.');
}

int tambah(int a, int b) {
  return a + b;
}

int kali(int a, int b) {
  return a * b;
}

double hitungLuasPersegiPanjang({
  required double panjang,
  required double lebar,
}) {
  return panjang * lebar;
}