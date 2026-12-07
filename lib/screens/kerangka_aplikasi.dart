import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../providers/tugas_provider.dart';

class KerangkaAplikasi extends StatelessWidget {
  final Widget child;
  final int selectedIndex;

  const KerangkaAplikasi({
    super.key,
    required this.child,
    required this.selectedIndex,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'TaskMate',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),

      body: child,

      // Memantau jumlah tugas aktif tanpa memantau seluruh provider.
      bottomNavigationBar: Selector<TugasProvider, int>(
        selector: (context, provider) => provider.jumlahAktif,
        builder: (context, jumlahAktif, child) {
          return NavigationBar(
            selectedIndex: selectedIndex,
            onDestinationSelected: (index) {
              if (index == 0) {
                context.go('/tugas');
              } else {
                context.go('/statistik');
              }
            },
            destinations: [
              NavigationDestination(
                icon: Badge(
                  isLabelVisible: jumlahAktif > 0,
                  label: Text('$jumlahAktif'),
                  child: const Icon(Icons.assignment_outlined),
                ),
                selectedIcon: Badge(
                  isLabelVisible: jumlahAktif > 0,
                  label: Text('$jumlahAktif'),
                  child: const Icon(Icons.assignment),
                ),
                label: 'Tugas',
              ),
              const NavigationDestination(
                icon: Icon(Icons.bar_chart_outlined),
                selectedIcon: Icon(Icons.bar_chart),
                label: 'Statistik',
              ),
            ],
          );
        },
      ),
    );
  }
}
