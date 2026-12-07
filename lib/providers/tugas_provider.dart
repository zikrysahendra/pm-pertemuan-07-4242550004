import 'package:flutter/foundation.dart';

import '../models/tugas_kuliah.dart';

class TugasProvider extends ChangeNotifier {
  // Daftar tugas disimpan secara privat.
  final List<TugasKuliah> _daftarTugas = [];

  // Getter untuk membaca daftar tugas.
  List<TugasKuliah> get daftarTugas => List.unmodifiable(_daftarTugas);

  // Menghitung jumlah seluruh tugas.
  int get jumlahTotal => _daftarTugas.length;

  // Menghitung jumlah tugas yang selesai.
  int get jumlahSelesai => _daftarTugas.where((tugas) => tugas.selesai).length;

  // Menghitung jumlah tugas yang masih aktif.
  int get jumlahAktif => _daftarTugas.where((tugas) => !tugas.selesai).length;

  // Menghitung persentase penyelesaian tugas.
  double get persentaseSelesai {
    if (jumlahTotal == 0) {
      return 0;
    }

    return jumlahSelesai / jumlahTotal * 100;
  }

  // Menambahkan tugas baru.
  void tambahTugas(TugasKuliah tugas) {
    _daftarTugas.add(tugas);
    notifyListeners();
  }

  // Menandai tugas selesai atau mengaktifkannya kembali.
  bool tandaiSelesai(String id) {
    final int index = _daftarTugas.indexWhere((tugas) => tugas.id == id);

    if (index == -1) {
      return false;
    }

    final TugasKuliah tugas = _daftarTugas[index];

    _daftarTugas[index] = tugas.copyWith(selesai: !tugas.selesai);

    notifyListeners();
    return true;
  }

  // Menghapus tugas berdasarkan ID.
  bool hapusTugas(String id) {
    final int jumlahSebelum = _daftarTugas.length;

    _daftarTugas.removeWhere((tugas) => tugas.id == id);

    final bool berhasil = _daftarTugas.length < jumlahSebelum;

    if (berhasil) {
      notifyListeners();
    }

    return berhasil;
  }
}
