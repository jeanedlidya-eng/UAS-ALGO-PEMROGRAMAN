class Mahasiswa {
  String nama;
  String jurusan;
  int semester;

  Mahasiswa({
    required this.nama,
    required this.jurusan,
    required this.semester,
  });

  void tampilkanData() {
    print('Nama     : $nama');
    print('Jurusan  : $jurusan');
    print('Semester : $semester');
  }

  void belajar() {
    print('$nama sedang belajar pemrograman Dart.');
  }
}

void main() {
  Mahasiswa mahasiswa1 = Mahasiswa(
    nama: 'Olivya',
    jurusan: 'Sistem Informasi',
    semester: 1,
  );

  print('=== PROFIL MAHASISWA ===');
  mahasiswa1.tampilkanData();

  print('\n=== AKTIVITAS ===');
  mahasiswa1.belajar();
}