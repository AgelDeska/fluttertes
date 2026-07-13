import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart'; // PERBAIKAN: Import ditambahkan
import '../../../core/theme/app_colors.dart';

class OnBoardingPage extends StatefulWidget {
  const OnBoardingPage({super.key});

  @override
  State<OnBoardingPage> createState() => _OnBoardingPageState();
}

class _OnBoardingPageState extends State<OnBoardingPage> {
  late final PageController _boardController;
  int _indexPage = 0;

  final List<Map<String, String>> _boardingData = [
    {
      "title": "Kenali Nutrisi Makananmu",
      "subTitle": "Pantau asupan kalori harian dengan mencatat jenis makanan secara instan dan akurat.",
      "icon": "Icons.local_fire_department_rounded"
    },
    {
      "title": "Pindai Lewat Kamera",
      "subTitle": "Cukup ambil foto makanan Anda melalui fitur 'Classify' dan sistem akan mendeteksi gizinya secara otomatis.",
      "icon": "Icons.camera_alt_rounded"
    },
    {
      "title": "Analisis Makro & Mikro",
      "subTitle": "Lihat ringkasan grafik protein, karbohidrat, dan lemak Anda untuk mencapai tubuh ideal.",
      "icon": "Icons.bar_chart_rounded"
    },
    {
      "title": "Siap Hidup Lebih Sehat?",
      "subTitle": "Atur parameter tubuh Anda dan mulai perjalanan pemantauan gizi harian sekarang juga!",
      "icon": "Icons.spa_rounded"
    }
  ];

  @override
  void initState() {
    super.initState();
    _boardController = PageController();
    _boardController.addListener(() {
      final int currentRound = _boardController.page?.round() ?? 0;
      if (_indexPage != currentRound) {
        setState(() {
          _indexPage = currentRound;
        });
      }
    });
  }

  @override
  void dispose() {
    _boardController.dispose();
    super.dispose();
  }

  // PERBAIKAN: Menambahkan penyimpanan SharedPreferences sebelum pindah ke /login
  void _onNext() async {
    if (_indexPage < _boardingData.length - 1) {
      _boardController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('has_seen_onboarding', true);

      if (mounted) {
        context.go('/login');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: <Widget>[
            // PERBAIKAN: Menghapus typo 'iif' menjadi 'if' biasa
            if (_indexPage < _boardingData.length - 1)
              Padding(
                padding: const EdgeInsets.only(right: 16, top: 8),
                child: Align(
                  alignment: Alignment.topRight,
                  child: TextButton(
                    onPressed: () async {
                      // PERBAIKAN: Simpan status onboarding selesai dulu baru pindah ke login
                      final prefs = await SharedPreferences.getInstance();
                      await prefs.setBool('has_seen_onboarding', true);
                      
                      if (mounted) {
                        context.go('/login');
                      }
                    },
                    child: const Text(
                      "Lewati",
                      style: TextStyle(
                        color: AppColors.textSecondary, 
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              )
            else
              const SizedBox(height: 48), 

            Expanded(
              child: PageView.builder(
                controller: _boardController,
                itemCount: _boardingData.length,
                itemBuilder: (context, index) {
                  return OnboardingLayout(
                    title: _boardingData[index]["title"]!,
                    subTitle: _boardingData[index]["subTitle"]!,
                    iconName: _boardingData[index]["icon"]!,
                    isDark: isDark,
                  );
                },
              ),
            ),
            
            Padding(
              padding: const EdgeInsets.all(24),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  Row(
                    children: List.generate(
                      _boardingData.length,
                      (index) => AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        width: index == _indexPage ? 24 : 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: index == _indexPage ? AppColors.primary : Colors.grey.withOpacity(0.4),
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                  ),
                  
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(horizontal: _indexPage == _boardingData.length - 1 ? 24 : 16, vertical: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      elevation: 0,
                    ),
                    onPressed: _onNext,
                    child: _indexPage == _boardingData.length - 1
                        ? const Text("Mulai Sekarang", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15))
                        : const Icon(Icons.arrow_forward_rounded, size: 20),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class OnboardingLayout extends StatelessWidget {
  final String title;
  final String subTitle;
  final String iconName;
  final bool isDark;

  const OnboardingLayout({
    super.key,
    required this.title,
    required this.subTitle,
    required this.iconName,
    required this.isDark,
  });

  IconData _getIconData(String name) {
    switch (name) {
      case 'Icons.camera_alt_rounded':
        return Icons.camera_alt_rounded;
      case 'Icons.bar_chart_rounded':
        return Icons.bar_chart_rounded;
      case 'Icons.spa_rounded':
        return Icons.spa_rounded;
      case 'Icons.local_fire_department_rounded':
      default:
        return Icons.local_fire_department_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          CircleAvatar(
            radius: 100,
            backgroundColor: isDark ? Colors.grey[900] : AppColors.primary.withOpacity(0.08),
            child: Icon(
              _getIconData(iconName),
              size: 90,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(height: 48),
          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: isDark ? Colors.white : AppColors.textPrimary,
              fontWeight: FontWeight.w900,
              fontSize: 24,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            subTitle,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: isDark ? Colors.grey[400] : AppColors.textSecondary,
              fontWeight: FontWeight.normal,
              fontSize: 14,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}