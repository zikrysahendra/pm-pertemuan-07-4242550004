import 'package:material_ui/material_ui.dart';

import '../models/tugas_kuliah.dart';

class KartuTugas extends StatelessWidget {
  final TugasKuliah tugas;
  final VoidCallback onSelesai;
  final VoidCallback onHapus;

  const KartuTugas({
    super.key,
    required this.tugas,
    required this.onSelesai,
    required this.onHapus,
  });

  String _formatTanggal(DateTime tanggal) {
    final hari = tanggal.day.toString().padLeft(2, '0');
    final bulan = tanggal.month.toString().padLeft(2, '0');
    final tahun = tanggal.year;

    return '$hari/$bulan/$tahun';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Checkbox(value: tugas.selesai, onChanged: (_) => onSelesai()),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    tugas.judul,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      decoration: tugas.selesai
                          ? TextDecoration.lineThrough
                          : null,
                    ),
                  ),

                  const SizedBox(height: 5),

                  Text(tugas.mataKuliah, style: theme.textTheme.bodyMedium),

                  const SizedBox(height: 5),

                  Row(
                    children: [
                      Icon(
                        Icons.calendar_today_outlined,
                        size: 14,
                        color: theme.colorScheme.secondary,
                      ),
                      const SizedBox(width: 6),
                      Flexible(
                        child: Text(
                          'Tenggat: ${_formatTanggal(tugas.tenggat)}',
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.bodySmall,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),

                  Chip(
                    visualDensity: VisualDensity.compact,
                    avatar: Icon(
                      tugas.selesai
                          ? Icons.check_circle
                          : Icons.pending_actions,
                      size: 16,
                    ),
                    label: Text(tugas.selesai ? 'Selesai' : 'Aktif'),
                  ),
                ],
              ),
            ),

            IconButton(
              tooltip: 'Hapus tugas',
              onPressed: onHapus,
              icon: const Icon(Icons.delete_outline),
            ),
          ],
        ),
      ),
    );
  }
}
