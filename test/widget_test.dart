import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:tugas_rutin_7_pencatat_tugas/main.dart';
import 'package:tugas_rutin_7_pencatat_tugas/providers/tugas_provider.dart';

void main() {
  testWidgets('TaskMate berhasil menampilkan halaman daftar tugas', (
    WidgetTester tester,
  ) async {
    // Menyediakan shared state untuk aplikasi.
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => TugasProvider(),
        child: const TaskMateApp(),
      ),
    );

    // Menunggu tampilan selesai dibangun.
    await tester.pumpAndSettle();

    // Memastikan halaman daftar tugas tampil.
    expect(find.text('Daftar Tugas Kuliah'), findsOneWidget);

    // Memastikan navigasi utama tersedia.
    expect(find.text('Tugas'), findsOneWidget);
    expect(find.text('Statistik'), findsOneWidget);
  });
}
