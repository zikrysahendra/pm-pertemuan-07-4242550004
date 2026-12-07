import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../providers/tugas_provider.dart';

class HalamanStatistik extends StatelessWidget {
  const HalamanStatistik({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 900),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Statistik Tugas',
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              Text(
                'Pantau perkembangan penyelesaian tugas kuliahmu.',
                style: theme.textTheme.bodyMedium,
              ),

              const SizedBox(height: 24),

              // Statistik total tugas.
              Selector<TugasProvider, int>(
                selector: (context, provider) => provider.jumlahTotal,
                builder: (context, jumlah, child) {
                  return KartuStatistik(
                    judul: 'Total Tugas',
                    nilai: '$jumlah',
                    keterangan: 'Seluruh tugas yang tercatat',
                    ikon: Icons.assignment_outlined,
                    warna: theme.colorScheme.primary,
                  );
                },
              ),

              const SizedBox(height: 12),

              // Statistik tugas selesai.
              Selector<TugasProvider, int>(
                selector: (context, provider) => provider.jumlahSelesai,
                builder: (context, jumlah, child) {
                  return KartuStatistik(
                    judul: 'Tugas Selesai',
                    nilai: '$jumlah',
                    keterangan: 'Tugas yang telah diselesaikan',
                    ikon: Icons.task_alt,
                    warna: theme.colorScheme.tertiary,
                  );
                },
              ),

              const SizedBox(height: 12),

              // Statistik persentase penyelesaian.
              Selector<TugasProvider, double>(
                selector: (context, provider) => provider.persentaseSelesai,
                builder: (context, persentase, child) {
                  return KartuStatistik(
                    judul: 'Persentase Penyelesaian',
                    nilai: '${persentase.toStringAsFixed(1)}%',
                    keterangan: 'Persentase tugas yang selesai',
                    ikon: Icons.pie_chart_outline,
                    warna: theme.colorScheme.secondary,
                    progress: persentase / 100,
                  );
                },
              ),

              const SizedBox(height: 24),

              // Informasi tugas yang masih aktif.
              Selector<TugasProvider, int>(
                selector: (context, provider) => provider.jumlahAktif,
                builder: (context, jumlahAktif, child) {
                  return Card(
                    child: ListTile(
                      leading: Icon(
                        Icons.pending_actions,
                        color: theme.colorScheme.primary,
                      ),
                      title: const Text('Tugas Aktif'),
                      subtitle: const Text('Tugas yang masih perlu dikerjakan'),
                      trailing: Text(
                        '$jumlahAktif',
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Widget untuk menampilkan satu informasi statistik.
class KartuStatistik extends StatelessWidget {
  final String judul;
  final String nilai;
  final String keterangan;
  final IconData ikon;
  final Color warna;
  final double? progress;

  const KartuStatistik({
    super.key,
    required this.judul,
    required this.nilai,
    required this.keterangan,
    required this.ikon,
    required this.warna,
    this.progress,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(ikon, color: warna, size: 28),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    judul,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            Text(
              nilai,
              style: theme.textTheme.headlineMedium?.copyWith(
                color: warna,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 6),

            Text(keterangan, style: theme.textTheme.bodyMedium),

            if (progress != null) ...[
              const SizedBox(height: 14),
              LinearProgressIndicator(
                value: progress,
                minHeight: 8,
                borderRadius: BorderRadius.circular(8),
                color: warna,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
