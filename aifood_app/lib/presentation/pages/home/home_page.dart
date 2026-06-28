import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../dashboard/dashboard_page.dart';
import '../classify/camera_page.dart';
import '../history/history_page.dart';
import '../profile/profile_page.dart';

class HomePage extends StatefulWidget {
  final Widget child;

  const HomePage({super.key, required this.child});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _pageIndexFromLocation(String location) {
    if (location.startsWith('/profile') || location.startsWith('/edit-profile')) return 3;
    if (location.startsWith('/history')) return 2;
    if (location.startsWith('/camera')) return 1;
    return 0;
  }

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
    final uri = GoRouter.of(context).routeInformationProvider.value.uri;
    final location = uri.path;
    final selectedIndex = _pageIndexFromLocation(location);

    return Scaffold(
      body: widget.child,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: (index) => context.go(_locationFromIndex(index)),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.camera_alt),
            label: 'Classify',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.history),
            label: 'History',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
