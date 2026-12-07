import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../providers/tugas_provider.dart';
import '../widgets/kartu_tugas.dart';

enum FilterTugas { semua, aktif, selesai }

class HalamanDaftarTugas extends StatefulWidget {
  const HalamanDaftarTugas({super.key});

  @override
  State<HalamanDaftarTugas> createState() => _HalamanDaftarTugasState();
}

class _HalamanDaftarTugasState extends State<HalamanDaftarTugas> {
  // Local state untuk pilihan filter.
  FilterTugas _filterAktif = FilterTugas.semua;

  @override
  Widget build(BuildContext context) {
    // Mengambil shared state dari Provider.
    final provider = context.watch<TugasProvider>();
    final semuaTugas = provider.daftarTugas;

    // Memfilter daftar tugas berdasarkan pilihan pengguna.
    final tugasTampil = semuaTugas.where((tugas) {
      switch (_filterAktif) {
        case FilterTugas.semua:
          return true;
        case FilterTugas.aktif:
          return !tugas.selesai;
        case FilterTugas.selesai:
          return tugas.selesai;
      }
    }).toList();

    // Mengurutkan tugas berdasarkan tenggat terdekat.
    tugasTampil.sort((a, b) => a.tenggat.compareTo(b.tenggat));

    final theme = Theme.of(context);

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Daftar Tugas Kuliah',
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 6),

              Text(
                'Atur dan pantau semua tugas perkuliahanmu.',
                style: theme.textTheme.bodyMedium,
              ),

              const SizedBox(height: 16),

              // Tombol menuju halaman tambah tugas.
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: () {
                    context.push('/tambah');
                  },
                  icon: const Icon(Icons.add),
                  label: const Text('Tambah Tugas'),
                ),
              ),

              const SizedBox(height: 16),

              // Filter merupakan local state.
              Wrap(
                spacing: 8,
                children: [
                  FilterChip(
                    label: Text('Semua (${semuaTugas.length})'),
                    selected: _filterAktif == FilterTugas.semua,
                    onSelected: (_) {
                      setState(() {
                        _filterAktif = FilterTugas.semua;
                      });
                    },
                  ),

                  FilterChip(
                    label: Text('Aktif (${provider.jumlahAktif})'),
                    selected: _filterAktif == FilterTugas.aktif,
                    onSelected: (_) {
                      setState(() {
                        _filterAktif = FilterTugas.aktif;
                      });
                    },
                  ),

                  FilterChip(
                    label: Text('Selesai (${provider.jumlahSelesai})'),
                    selected: _filterAktif == FilterTugas.selesai,
                    onSelected: (_) {
                      setState(() {
                        _filterAktif = FilterTugas.selesai;
                      });
                    },
                  ),
                ],
              ),
            ],
          ),
        ),

        // Daftar tugas yang sudah difilter.
        Expanded(
          child: tugasTampil.isEmpty
              ? Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.assignment_outlined,
                        size: 64,
                        color: theme.colorScheme.secondary,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Belum ada tugas pada kategori ini.',
                        textAlign: TextAlign.center,
                        style: theme.textTheme.bodyLarge,
                      ),
                    ],
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                  itemCount: tugasTampil.length,
                  itemBuilder: (context, index) {
                    final tugas = tugasTampil[index];

                    return KartuTugas(
                      tugas: tugas,

                      onSelesai: () {
                        context.read<TugasProvider>().tandaiSelesai(tugas.id);
                      },

                      onHapus: () {
                        context.read<TugasProvider>().hapusTugas(tugas.id);

                        ScaffoldMessenger.of(context)
                          ..hideCurrentSnackBar()
                          ..showSnackBar(
                            SnackBar(
                              content: Text('${tugas.judul} berhasil dihapus.'),
                            ),
                          );
                      },
                    );
                  },
                ),
        ),
      ],
    );
  }
}
