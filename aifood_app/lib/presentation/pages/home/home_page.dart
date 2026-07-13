import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';

class HomePage extends StatefulWidget {
  // child dibuat opsional agar 'const HomePage()' di app_router.dart tidak error
  final Widget? child;

  const HomePage({super.key, this.child});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Menentukan index tab aktif berdasarkan path URL saat ini
  int _pageIndexFromLocation(String location) {
    if (location.startsWith('/profile') || location.startsWith('/edit-profile')) return 3;
    if (location.startsWith('/history')) return 2;
    if (location.startsWith('/camera')) return 1;
    return 0; // Default ke /dashboard
  }

  // Mengembalikan path URL berdasarkan index tab yang ditekan
  String _locationFromIndex(int index) {
    switch (index) {
      case 1:
        return '/camera';
      case 2:
        return '/history';
      case 3:
        return '/profile';
      case 0:
      default:
        return '/dashboard';
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final String location = GoRouterState.of(context).uri.path;
    final int selectedIndex = _pageIndexFromLocation(location);

    return Scaffold(
      // Jika widget.child tidak diisi (dipanggil dari path '/'), tampilkan loading
      // sebentar lalu redirect ditangani oleh app_router, bukan widget ini.
      body: widget.child ?? const SizedBox.shrink(),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: isDark ? Colors.black26 : Colors.grey.withAlpha(40),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: selectedIndex,
          onTap: (index) => context.go(_locationFromIndex(index)),
          type: BottomNavigationBarType.fixed,
          backgroundColor: isDark ? Colors.grey[900] : Colors.white,
          selectedItemColor: AppColors.primary,
          unselectedItemColor: isDark ? Colors.grey[500] : Colors.grey[600],
          selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
          unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.w500, fontSize: 12),
          elevation: 0,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.dashboard_outlined),
              activeIcon: Icon(Icons.dashboard_rounded),
              label: 'Dashboard',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.camera_alt_outlined),
              activeIcon: Icon(Icons.camera_alt_rounded),
              label: 'Classify',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.history_toggle_off_rounded),
              activeIcon: Icon(Icons.history_rounded),
              label: 'History',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline_rounded),
              activeIcon: Icon(Icons.person_rounded),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}