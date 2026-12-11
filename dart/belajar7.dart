void main() {
  // LIST: menyimpan banyak data
  List<String> namaMahasiswa = [
    'Olivya',
    'Alex',
    'Bayu',
    'Cinta',
  ];

  print('=== DATA MAHASISWA ===');

  for (String nama in namaMahasiswa) {
    print(nama);
  }

  namaMahasiswa.add('Rina');

  print('\nSetelah menambahkan data:');
  print(namaMahasiswa);

  // SET: menyimpan data unik
  Set<String> jurusan = {
    'Sistem Informasi',
    'Informatika',
    'Manejemen',
  };

  print('\n=== DAFTAR JURUSAN UNIK ===');
  print(jurusan);

  // MAP: menyimpan data dalam bentuk key dan value
  Map<String, dynamic> mahasiswa = {
    'nama': 'Olivya',
    'umur': 20,
    'jurusan': 'Sistem Informasi',
  };

  print('\n=== PROFIL MAHASISWA ===');
  print('Nama: ${mahasiswa['nama']}');
  print('Umur: ${mahasiswa['umur']}');
  print('Jurusan: ${mahasiswa['jurusan']}');
}