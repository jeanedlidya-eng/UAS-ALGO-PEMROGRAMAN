import 'dart:async';

Future<String> ambilData() async {
  await Future.delayed(const Duration(seconds: 2));
  return 'Data mahasiswa berhasil diterima.';
}

Stream<int> hitungAngka() async* {
  for (int i = 1; i <= 5; i++) {
    await Future.delayed(const Duration(milliseconds: 500));
    yield i;
  }
}

Future<void> main() async {
  print('=== CONTOH FUTURE ===');
  print('Mengambil data...');

  String hasil = await ambilData();
  print(hasil);

  print('\n=== CONTOH STREAM ===');
  print('Menghitung angka:');

  await for (int angka in hitungAngka()) {
    print('Angka ke-$angka');
  }

  print('\nProgram selesai.');
}