
import 'package:flutter/material.dart';

void main() {
  runApp(const KalkulatorApp());
}

class KalkulatorApp extends StatelessWidget {
  const KalkulatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Kalkulator Jeaned (D0426512)',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF10131C),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF10131C),
          foregroundColor: Colors.white,
        ),
      ),
      home: const KalkulatorPage(),
    );
  }
}

class KalkulatorPage extends StatefulWidget {
  const KalkulatorPage({super.key});

  @override
  State<KalkulatorPage> createState() => _KalkulatorPageState();
}

class _KalkulatorPageState extends State<KalkulatorPage> {
  String angka = '0';
  String riwayat = '';
  double? nilaiPertama;
  String operasi = '';
  bool angkaBaru = true;

  void tekan(String tombol) {
    setState(() {
      if (tombol == 'AC') {
        angka = '0';
        riwayat = '';
        nilaiPertama = null;
        operasi = '';
        angkaBaru = true;
        return;
      }

      if (tombol == 'DEL') {
        if (angka != 'Error' &&
            !angkaBaru &&
            angka.length > 1) {
          angka = angka.substring(0, angka.length - 1);
        } else {
          angka = '0';
          angkaBaru = true;
        }
        return;
      }

      if (['+', '-', '×', '÷'].contains(tombol)) {
        if (angka == 'Error') return;

        nilaiPertama = double.tryParse(angka);
        operasi = tombol;
        riwayat = '$angka $operasi';
        angkaBaru = true;
        return;
      }

      if (tombol == '%') {
        final nilai = double.tryParse(angka);
        if (nilai != null) {
          angka = format(nilai / 100);
        }
        angkaBaru = true;
        return;
      }

      if (tombol == '+/-') {
        final nilai = double.tryParse(angka);
        if (nilai != null) {
          angka = format(-nilai);
        }
        return;
      }

      if (tombol == '.') {
        if (angka == 'Error') return;

        if (angkaBaru) {
          angka = '0.';
          angkaBaru = false;
        } else if (!angka.contains('.')) {
          angka += '.';
        }
        return;
      }

      if (tombol == '=') {
        hitung();
        return;
      }

      if ('0123456789'.contains(tombol)) {
        if (angkaBaru || angka == '0' || angka == 'Error') {
          angka = tombol;
          angkaBaru = false;
        } else if (angka.length < 15) {
          angka += tombol;
        }
      }
    });
  }

  void hitung() {
    if (nilaiPertama == null || operasi.isEmpty) return;

    final a = nilaiPertama!;
    final b = double.tryParse(angka);

    if (b == null) return;

    double hasil;

    switch (operasi) {
      case '+':
        hasil = a + b;
        break;
      case '-':
        hasil = a - b;
        break;
      case '×':
        hasil = a * b;
        break;
      case '÷':
        if (b == 0) {
          angka = 'Error';
          riwayat = 'Tidak bisa membagi dengan nol';
          operasi = '';
          nilaiPertama = null;
          angkaBaru = true;
          return;
        }
        hasil = a / b;
        break;
      default:
        return;
    }

    riwayat = '${format(a)} $operasi ${format(b)} =';
    angka = format(hasil);
    nilaiPertama = null;
    operasi = '';
    angkaBaru = true;
  }

  String format(double nilai) {
    if (!nilai.isFinite) return 'Error';
    if (nilai == 0) return '0';

    if (nilai.abs() < 1e12 &&
        nilai == nilai.truncateToDouble()) {
      return nilai.toInt().toString();
    }

    return nilai.toStringAsPrecision(9).replaceFirst(
      RegExp(r'\.?0+$'),
      '',
    );
  }

  Widget buatTombol(
    String teks, {
    Color? warna,
    Color warnaTeks = Colors.white,
  }) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(4),
        child: SizedBox.expand(
          child: ElevatedButton(
            onPressed: () => tekan(teks),
            style: ElevatedButton.styleFrom(
              backgroundColor:
                  warna ?? const Color(0xFF202638),
              foregroundColor: warnaTeks,
              elevation: 0,
              padding: EdgeInsets.zero,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
            ),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                teks,
                style: const TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget buatBaris(List<Widget> tombol) {
    return Expanded(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: tombol,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const fungsi = Color(0xFF353C50);
    const operator = Color(0xFF8174F8);
    const hasil = Color(0xFF63DDB1);

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            'KALKULATOR JEANED (D0426512)',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.5,
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return Padding(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
              child: Column(
                children: [
                  Expanded(
                    flex: 4,
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 16,
                      ),
                      alignment: Alignment.bottomRight,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          ConstrainedBox(
                            constraints: BoxConstraints(
                              maxWidth: constraints.maxWidth,
                            ),
                            child: Text(
                              riwayat,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.right,
                              style: const TextStyle(
                                fontSize: 16,
                                color: Colors.white54,
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          SizedBox(
                            width: double.infinity,
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              alignment: Alignment.centerRight,
                              child: Text(
                                angka,
                                maxLines: 1,
                                style: const TextStyle(
                                  fontSize: 58,
                                  fontWeight: FontWeight.w300,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 6,
                    child: Column(
                      children: [
                        buatBaris([
                          buatTombol('AC', warna: fungsi),
                          buatTombol('DEL', warna: fungsi),
                          buatTombol('%', warna: fungsi),
                          buatTombol('÷', warna: operator),
                        ]),
                        buatBaris([
                          buatTombol('7'),
                          buatTombol('8'),
                          buatTombol('9'),
                          buatTombol('×', warna: operator),
                        ]),
                        buatBaris([
                          buatTombol('4'),
                          buatTombol('5'),
                          buatTombol('6'),
                          buatTombol('-', warna: operator),
                        ]),
                        buatBaris([
                          buatTombol('1'),
                          buatTombol('2'),
                          buatTombol('3'),
                          buatTombol('+', warna: operator),
                        ]),
                        buatBaris([
                          buatTombol('+/-', warna: fungsi),
                          buatTombol('0'),
                          buatTombol('.', warna: fungsi),
                          buatTombol(
                            '=',
                            warna: hasil,
                            warnaTeks: const Color(0xFF10131C),
                          ),
                        ]),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
