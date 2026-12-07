import 'package:go_router/go_router.dart';

import '../screens/kerangka_aplikasi.dart';
import '../screens/halaman_daftar_tugas.dart';
import '../screens/halaman_form_tugas.dart';
import '../screens/halaman_statistik.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/tugas',

  routes: [
    // Halaman utama dengan navigasi bersama.
    ShellRoute(
      builder: (context, state, child) {
        final int selectedIndex = state.matchedLocation == '/statistik' ? 1 : 0;

        return KerangkaAplikasi(selectedIndex: selectedIndex, child: child);
      },

      routes: [
        GoRoute(
          path: '/tugas',
          builder: (context, state) {
            return const HalamanDaftarTugas();
          },
        ),

        GoRoute(
          path: '/statistik',
          builder: (context, state) {
            return const HalamanStatistik();
          },
        ),
      ],
    ),

    // Form tambah tugas ditampilkan di luar navigasi utama.
    GoRoute(
      path: '/tambah',
      builder: (context, state) {
        return const HalamanFormTugas();
      },
    ),
  ],
);
