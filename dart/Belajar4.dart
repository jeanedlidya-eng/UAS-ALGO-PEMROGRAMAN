
void main() {
  double angka1 = 20;
  double angka2 = 5;

  // 1. Operator Aritmatika
  print('=== OPERATOR ARITMATIKA ===');
  print('Penjumlahan : ${angka1 + angka2}');
  print('Pengurangan : ${angka1 - angka2}');
  print('Perkalian   : ${angka1 * angka2}');
  print('Pembagian   : ${angka1 / angka2}');
  print('Sisa bagi   : ${angka1 % angka2}');

  // 2. Operator Perbandingan
  print('\n=== OPERATOR PERBANDINGAN ===');
  print('Angka 1 > angka 2  : ${angka1 > angka2}');
  print('Angka 1 < angka 2  : ${angka1 < angka2}');
  print('Angka 1 == angka 2 : ${angka1 == angka2}');
  print('Angka 1 != angka 2 : ${angka1 != angka2}');

  // 3. Operator Logika
  print('\n=== OPERATOR LOGIKA ===');
  bool kondisi1 = angka1 > angka2;
  bool kondisi2 = angka2 > 10;

  print('Kondisi 1 : $kondisi1');
  print('Kondisi 2 : $kondisi2');
  print('AND       : ${kondisi1 && kondisi2}');
  print('OR        : ${kondisi1 || kondisi2}');
  print('NOT       : ${!kondisi1}');

  // 4. Operator Penugasan
  print('\n=== OPERATOR PENUGASAN ===');
  int nilai = 10;

  print('Nilai awal : $nilai');

  nilai += 5;
  print('Setelah += 5 : $nilai');

  nilai -= 3;
  print('Setelah -= 3 : $nilai');

  nilai *= 2;
  print('Setelah *= 2 : $nilai');

  nilai ~/= 4;
  print('Setelah ~/= 4 : $nilai');
}