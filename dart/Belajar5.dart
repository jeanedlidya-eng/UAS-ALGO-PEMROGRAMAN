void main() {
  int nilai = 85;

  print('=== PENILAIAN MAHASISWA ===');

  if (nilai >= 90) {
    print('Predikat: A');
  } else if (nilai >= 80) {
    print('Predikat: B');
  } else if (nilai >= 70) {
    print('Predikat: C');
  } else {
    print('Predikat: D');
  }

  print('\n=== PEMILIHAN HARI ===');

  int hari = 4;

  switch (hari) {
    case 1:
      print('Senin');
      break;
    case 2:
      print('Selasa');
      break;
    case 3:
      print('Rabu');
      break;
    default:
      print('Hari tidak tersedia');
  }

  print('\n=== PERULANGAN FOR ===');

  for (int i = 1; i <= 5; i++) {
    print('Perulangan ke-$i');
  }

  print('\n=== PERULANGAN WHILE ===');

  int angka = 1;

  while (angka <= 3) {
    print('Angka: $angka');
    angka++;
  }

  print('\n=== PERULANGAN DO-WHILE ===');

  int nomor = 1;

  do {
    print('Nomor: $nomor');
    nomor++;
  } while (nomor <= 3);
}