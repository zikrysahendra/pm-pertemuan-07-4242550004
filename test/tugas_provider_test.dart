import 'package:flutter_test/flutter_test.dart';

import 'package:tugas_rutin_7_pencatat_tugas/models/tugas_kuliah.dart';
import 'package:tugas_rutin_7_pencatat_tugas/providers/tugas_provider.dart';

void main() {
  late TugasProvider provider;

  // Membuat Provider baru untuk setiap pengujian.
  setUp(() {
    provider = TugasProvider();
  });

  // Melepaskan sumber daya setelah pengujian selesai.
  tearDown(() {
    provider.dispose();
  });

  // Data contoh yang digunakan dalam pengujian.
  TugasKuliah buatTugasContoh() {
    return TugasKuliah(
      id: 'tugas-001',
      judul: 'Membuat Laporan Praktikum',
      mataKuliah: 'Pemrograman Mobile',
      tenggat: DateTime(2026, 12, 15),
    );
  }

  // TEST 1: Menguji penambahan tugas.
  test('Menambahkan tugas baru ke dalam Provider', () {
    final tugas = buatTugasContoh();

    provider.tambahTugas(tugas);

    expect(provider.jumlahTotal, 1);
    expect(provider.jumlahAktif, 1);
    expect(provider.jumlahSelesai, 0);

    expect(provider.daftarTugas.first.judul, 'Membuat Laporan Praktikum');
  });

  // TEST 2: Menguji perubahan status tugas.
  test('Menandai tugas sebagai selesai', () {
    final tugas = buatTugasContoh();

    provider.tambahTugas(tugas);

    final bool berhasil = provider.tandaiSelesai('tugas-001');

    expect(berhasil, isTrue);
    expect(provider.jumlahTotal, 1);
    expect(provider.jumlahSelesai, 1);
    expect(provider.jumlahAktif, 0);
    expect(provider.persentaseSelesai, 100);

    expect(provider.daftarTugas.first.selesai, isTrue);
  });

  // TEST 3: Menguji penghapusan tugas.
  test('Menghapus tugas dari Provider', () {
    final tugas = buatTugasContoh();

    provider.tambahTugas(tugas);

    final bool berhasil = provider.hapusTugas('tugas-001');

    expect(berhasil, isTrue);
    expect(provider.jumlahTotal, 0);
    expect(provider.jumlahAktif, 0);
    expect(provider.jumlahSelesai, 0);
    expect(provider.persentaseSelesai, 0);

    expect(provider.daftarTugas, isEmpty);
  });
}
