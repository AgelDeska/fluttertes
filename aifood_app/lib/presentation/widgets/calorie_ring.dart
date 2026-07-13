import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

class CalorieRing extends StatelessWidget {
  final double calories;
  final double dailyGoal;

  const CalorieRing({
    super.key,
    required this.calories,
    required this.dailyGoal,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    // Mencegah pembagian dengan angka 0
    final percentage = dailyGoal > 0 ? (calories / dailyGoal) : 0.0;
    final isOverGoal = percentage > 1.0;

    return Stack(
      alignment: Alignment.center,
      children: [
        // Linggkarang Progress Utama
        SizedBox(
          width: 130, // Sedikit diperbesar agar teks di dalam tidak terlalu padat
          height: 130,
          child: CircularProgressIndicator(
            value: percentage.clamp(0.0, 1.0),
            strokeWidth: 10, // Dipertebal agar terlihat lebih premium
            strokeCap: StrokeCap.round, // Membuat ujung garis lingkaran melengkung modern
            backgroundColor: isDark ? Colors.grey[800] : Colors.grey[200],
            valueColor: AlwaysStoppedAnimation<Color>(
              isOverGoal ? AppColors.dangerRose : AppColors.primary,
            ),
          ),
        ),
        
        // Informasi Angka Kalori di Tengah Ring
        Column(
          mainAxisSize: MainAxisSize.min, // Memastikan stack terpusat sempurna
          children: [
            Text(
              calories.toStringAsFixed(0),
              style: textTheme.displayLarge?.copyWith(
                fontSize: 26, // Disesuaikan ukuran proporsionalnya
                fontWeight: FontWeight.w800, // Membuat angka lebih tegas
                color: isOverGoal 
                    ? AppColors.dangerRose 
                    : (isDark ? Colors.white : AppColors.textPrimary),
              ),
            ),
            const SizedBox(height: 2),
            Text(
              'dari ${dailyGoal.toStringAsFixed(0)} kcal',
              style: textTheme.bodySmall?.copyWith(
                fontWeight: FontWeight.w500,
                color: isDark ? Colors.grey[400] : AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ],
    );
  }
}