import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';

// IMPORT HALAMAN: Menggunakan relative path untuk keluar folder 'home' lalu masuk ke fitur masing-masing
import '../dashboard/dashboard_page.dart';
import '../history/history_page.dart';
import '../profile/profile_page.dart';

class HomePage extends StatefulWidget {
  // child dibuat opsional agar pembuatan 'const HomePage()' di app_router tidak memicu garis merah
  final Widget? child;

  const HomePage({super.key, this.child});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  @override
  void initState() {
    super.initState();
    // Trik Pemutus Error Exception '/':
    // Jika setelah login aplikasi mendarat di '/', kita paksa GoRouter pindah ke '/dashboard'
    // menggunakan PostFrameCallback agar tidak mengganggu proses render utama.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        final String currentPath = GoRouterState.of(context).uri.path;
        if (currentPath == '/') {
          context.go('/dashboard');
        }
      }
    });
  }

  // Menentukan index tab aktif berdasarkan path URL saat ini
  int _pageIndexFromLocation(String location) {
    if (location == '/' || location.startsWith('/dashboard')) return 0;
    if (location.startsWith('/camera') || location.startsWith('/classify-result') || location.startsWith('/manual-input')) return 1;
    if (location.startsWith('/history') || location.startsWith('/history-detail')) return 2;
    if (location.startsWith('/profile') || location.startsWith('/edit-profile')) return 3;
    return 0; // Default fallback ke Dashboard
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

  // Merender widget halaman secara mandiri jika router tidak menyuntikkan parameter child
  Widget _buildFallbackBody(String location) {
    if (location.startsWith('/profile') || location.startsWith('/edit-profile')) {
      return const ProfilePage();
    }
    if (location.startsWith('/history') || location.startsWith('/history-detail')) {
      return const HistoryPage();
    }
    if (location.startsWith('/camera') || location.startsWith('/classify-result') || location.startsWith('/manual-input')) {
      return const Center(child: Text('Halaman Kamera / Classify')); 
    }
    // Jika rute adalah '/' atau '/dashboard'
    return const DashboardPage();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    // Mengambil lokasi path secara aman dari GoRouterState terbaru
    final String location = GoRouterState.of(context).uri.path;
    final int selectedIndex = _pageIndexFromLocation(location);

    return Scaffold(
      // Jika widget.child bawaan router ada, pakai widget.child. Jika kosong, pakai fallback body
      body: widget.child ?? _buildFallbackBody(location),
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
          onTap: (index) {
            // Berpindah tab menggunakan context.go agar state url GoRouter ikut sinkron
            context.go(_locationFromIndex(index));
          },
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
              label: 'Riwayat',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline_rounded),
              activeIcon: Icon(Icons.person_rounded),
              label: 'Profil',
            ),
          ],
        ),
      ),
    );
  }
}