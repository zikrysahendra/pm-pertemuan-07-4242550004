import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../models/tugas_kuliah.dart';
import '../providers/tugas_provider.dart';

class HalamanFormTugas extends StatefulWidget {
  const HalamanFormTugas({super.key});

  @override
  State<HalamanFormTugas> createState() => _HalamanFormTugasState();
}

class _HalamanFormTugasState extends State<HalamanFormTugas> {
  final _formKey = GlobalKey<FormState>();

  // Controller untuk membaca input pengguna.
  late final TextEditingController _judulController;
  late final TextEditingController _mataKuliahController;

  // State lokal untuk menyimpan pilihan tanggal.
  DateTime _tenggat = DateTime.now().add(const Duration(days: 7));

  @override
  void initState() {
    super.initState();

    // Controller dibuat ketika halaman pertama kali dibuat.
    _judulController = TextEditingController();
    _mataKuliahController = TextEditingController();
  }

  @override
  void dispose() {
    // Controller dibuang ketika halaman tidak digunakan lagi.
    _judulController.dispose();
    _mataKuliahController.dispose();

    super.dispose();
  }

  String _formatTanggal(DateTime tanggal) {
    final hari = tanggal.day.toString().padLeft(2, '0');
    final bulan = tanggal.month.toString().padLeft(2, '0');
    final tahun = tanggal.year;

    return '$hari/$bulan/$tahun';
  }

  // Membuka kalender untuk memilih tenggat tugas.
  Future<void> _pilihTanggal() async {
    final sekarang = DateTime.now();

    final DateTime? tanggal = await showDatePicker(
      context: context,
      initialDate: _tenggat,
      firstDate: DateTime(sekarang.year, sekarang.month, sekarang.day),
      lastDate: sekarang.add(const Duration(days: 365 * 5)),
      helpText: 'Pilih tenggat tugas',
      cancelText: 'Batal',
      confirmText: 'Pilih',
    );

    if (tanggal != null && mounted) {
      setState(() {
        _tenggat = tanggal;
      });
    }
  }

  // Menambahkan tugas ke shared state.
  void _simpanTugas() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final tugas = TugasKuliah(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      judul: _judulController.text.trim(),
      mataKuliah: _mataKuliahController.text.trim(),
      tenggat: _tenggat,
    );

    context.read<TugasProvider>().tambahTugas(tugas);

    // Kembali ke halaman daftar setelah berhasil disimpan.
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Tambah Tugas'),
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: const Icon(Icons.arrow_back),
          tooltip: 'Kembali',
        ),
      ),

      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: Form(
              key: _formKey,
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  Icon(
                    Icons.assignment_add,
                    size: 64,
                    color: theme.colorScheme.primary,
                  ),

                  const SizedBox(height: 20),

                  Text(
                    'Catat Tugas Baru',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    'Lengkapi informasi tugas kuliahmu '
                    'agar tidak melewatkan tenggat.',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyMedium,
                  ),

                  const SizedBox(height: 28),

                  TextFormField(
                    controller: _judulController,
                    textCapitalization: TextCapitalization.sentences,
                    decoration: const InputDecoration(
                      labelText: 'Judul Tugas',
                      hintText: 'Contoh: Membuat laporan praktikum',
                      prefixIcon: Icon(Icons.assignment_outlined),
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Judul tugas wajib diisi.';
                      }

                      return null;
                    },
                  ),

                  const SizedBox(height: 18),

                  TextFormField(
                    controller: _mataKuliahController,
                    textCapitalization: TextCapitalization.words,
                    decoration: const InputDecoration(
                      labelText: 'Mata Kuliah',
                      hintText: 'Contoh: Pemrograman Mobile',
                      prefixIcon: Icon(Icons.menu_book_outlined),
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Mata kuliah wajib diisi.';
                      }

                      return null;
                    },
                  ),

                  const SizedBox(height: 22),

                  Text(
                    'Tenggat Pengumpulan',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Card(
                    child: ListTile(
                      leading: const Icon(Icons.calendar_month),
                      title: Text(_formatTanggal(_tenggat)),
                      subtitle: const Text('Tanggal batas pengumpulan tugas'),
                      trailing: const Icon(Icons.edit_calendar),
                      onTap: _pilihTanggal,
                    ),
                  ),

                  const SizedBox(height: 30),

                  FilledButton.icon(
                    onPressed: _simpanTugas,
                    icon: const Icon(Icons.save_outlined),
                    label: const Text('Simpan Tugas'),
                  ),

                  const SizedBox(height: 12),

                  OutlinedButton(
                    onPressed: () => context.pop(),
                    child: const Text('Batal'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
