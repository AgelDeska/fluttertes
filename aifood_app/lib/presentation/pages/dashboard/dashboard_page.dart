import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../bloc/dashboard/dashboard_cubit.dart';
import '../../bloc/dashboard/dashboard_state.dart';
import '../../bloc/profile/profile_cubit.dart';
import '../../bloc/profile/profile_state.dart';
import '../../../core/theme/app_colors.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  @override
  void initState() {
    super.initState();
    context.read<DashboardCubit>().getDashboardData();
    context.read<ProfileCubit>().getProfile();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return BlocBuilder<DashboardCubit, DashboardState>(
      builder: (context, state) {
        
        // =============== DEKLARASI LOGIKA UTAMA (AMAN & BEBAS ERROR COLECTION-IF) ===============
        List<dynamic> todayMeals = [];
        double targetCalories = 2000.0;
        double progressRatio = 0.0;

        if (state is DashboardLoaded) {
          final now = DateTime.now();
          // Filter data riwayat makanan khusus untuk hari ini saja
          todayMeals = state.recentMeals.where((meal) {
            final mealDate = meal.timestamp.toLocal();
            return mealDate.year == now.year &&
                   mealDate.month == now.month &&
                   mealDate.day == now.day;
          }).toList();

          // Ambil batas target kalori harian dinamis dari ProfileCubit
          if (context.read<ProfileCubit>().state is ProfileLoaded) {
            final pState = context.read<ProfileCubit>().state as ProfileLoaded;
            targetCalories = (pState.profile['target_calories'] as num?)?.toDouble() ?? 2000.0;
          }

          progressRatio = targetCalories > 0 ? (state.totalCalories / targetCalories) : 0.0;
        }
        // ====================================================================================

        return Scaffold(
          backgroundColor: isDark ? Colors.black : Colors.white,
          body: SafeArea(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  
                  // ================= 1. HEADER PENGGUNA PREMIUM =================
                  BlocBuilder<ProfileCubit, ProfileState>(
                    builder: (context, profileState) {
                      final userName = (profileState is ProfileLoaded)
                          ? profileState.profile['name'] as String? ?? 'Pengguna'
                          : 'Pengguna';
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Halo, $userName',
                                style: TextStyle(
                                  fontSize: 24, 
                                  fontWeight: FontWeight.w800,
                                  color: isDark ? Colors.white : AppColors.textPrimary,
                                  letterSpacing: -0.5,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Pantau terus target nutrisimu hari ini',
                                style: TextStyle(
                                  fontSize: 13, 
                                  color: isDark ? Colors.grey[400] : AppColors.textSecondary, 
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                          Container(
                            height: 44,
                            width: 44,
                            decoration: BoxDecoration(
                              color: isDark ? Colors.grey[900] : Colors.grey[50],
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(color: isDark ? Colors.grey[800]! : Colors.grey[200]!),
                            ),
                            child: const Icon(
                              Icons.notifications_none_rounded, 
                              color: AppColors.primary, 
                              size: 22,
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                  const SizedBox(height: 28),

                  if (state is DashboardLoading || state is DashboardInitial)
                    Center(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 80),
                        child: Container(
                          width: 60,
                          height: 60,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: AppColors.primary.withAlpha(20),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: const CircularProgressIndicator(
                            strokeWidth: 3,
                            valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
                          ),
                        ),
                      ),
                    )
                  else if (state is DashboardLoaded) ...[
                    
                    // ================= 2. KARTU RINGKASAN ENERGI DAN KALORI =================
                    Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: isDark ? Colors.grey[900] : Colors.grey[50],
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(color: isDark ? Colors.grey[800]! : Colors.grey[200]!),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'TOTAL ENERGI DIKONSUMSI',
                                style: TextStyle(
                                  fontSize: 11, 
                                  fontWeight: FontWeight.bold, 
                                  color: Colors.grey[500], 
                                  letterSpacing: 0.8,
                                ),
                              ),
                              const Icon(Icons.local_fire_department_rounded, color: AppColors.primary, size: 20),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.baseline,
                            textBaseline: TextBaseline.alphabetic,
                            children: [
                              Text(
                                state.totalCalories.toStringAsFixed(0),
                                style: TextStyle(
                                  fontSize: 42, 
                                  fontWeight: FontWeight.w900, 
                                  color: isDark ? Colors.white : AppColors.textPrimary,
                                  letterSpacing: -1,
                                ),
                              ),
                              const SizedBox(width: 6),
                              Text(
                                '/ ${targetCalories.toStringAsFixed(0)} kcal',
                                style: TextStyle(
                                  fontSize: 14, 
                                  color: Colors.grey[500], 
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          
                          // Bar Indikator Progres Utama Kalori
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: LinearProgressIndicator(
                              value: progressRatio.clamp(0.0, 1.0),
                              minHeight: 6,
                              backgroundColor: isDark ? Colors.grey[800] : Colors.grey[200],
                              valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
                            ),
                          ),
                          const SizedBox(height: 24),
                          
                          // PROGRES BAR NUTRISI MAKRO (DENGAN KONDISI BENING JIKA NILAI 0)
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: state.nutrition.entries.map((entry) {
                              Color macroColor = AppColors.primary;
                              if (entry.key.toLowerCase().contains('protein')) macroColor = Colors.green;
                              if (entry.key.toLowerCase().contains('lemak')) macroColor = Colors.amber[700]!;
                              if (entry.key.toLowerCase().contains('karbo')) macroColor = Colors.deepOrange;

                              final bool isZero = entry.value <= 0;

                              return Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 4.0),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        entry.key.toUpperCase(),
                                        style: TextStyle(
                                          color: Colors.grey[500], 
                                          fontSize: 11, 
                                          fontWeight: FontWeight.bold,
                                          letterSpacing: 0.3,
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      const SizedBox(height: 6),
                                      Text(
                                        '${entry.value.toStringAsFixed(0)} g',
                                        style: TextStyle(
                                          fontWeight: FontWeight.w800, 
                                          fontSize: 14, 
                                          color: isDark ? Colors.white : AppColors.textPrimary,
                                        ),
                                      ),
                                      const SizedBox(height: 8),
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(4),
                                        child: LinearProgressIndicator(
                                          value: isZero ? 0.0 : 0.65,
                                          minHeight: 4,
                                          backgroundColor: isDark ? Colors.grey[800] : Colors.grey[200],
                                          valueColor: AlwaysStoppedAnimation<Color>(
                                            isZero ? Colors.transparent : macroColor,
                                          ),
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 28),

                    // ================= 3. MENU AKSI CEPAT =================
                    Text(
                      'PILIH METODE PEMINDAIAN',
                      style: TextStyle(
                        fontSize: 11, 
                        fontWeight: FontWeight.bold, 
                        color: Colors.grey[500], 
                        letterSpacing: 0.8,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        _QuickActionButton(
                          icon: Icons.center_focus_strong_rounded,
                          label: 'Pindai AI',
                          onTap: () => context.go('/camera'),
                          isDark: isDark,
                        ),
                        const SizedBox(width: 12),
                        _QuickActionButton(
                          icon: Icons.analytics_outlined,
                          label: 'Riwayat',
                          onTap: () => context.go('/history'),
                          isDark: isDark,
                        ),
                        const SizedBox(width: 12),
                        _QuickActionButton(
                          icon: Icons.account_circle_outlined,
                          label: 'Profil',
                          onTap: () => context.go('/profile'),
                          isDark: isDark,
                        ),
                      ],
                    ),
                    const SizedBox(height: 32),

                    // ================= 4. RIWAYAT KONSUMSI MAKANAN HARI INI =================
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'KONSUMSI HARI INI',
                          style: TextStyle(
                            fontSize: 11, 
                            fontWeight: FontWeight.bold, 
                            color: Colors.grey[500], 
                            letterSpacing: 0.8,
                          ),
                        ),
                        if (todayMeals.isNotEmpty)
                          GestureDetector(
                            onTap: () => context.go('/history'),
                            child: const Text(
                              'Lihat Semua',
                              style: TextStyle(fontSize: 12, color: AppColors.primary, fontWeight: FontWeight.bold),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    
                    if (todayMeals.isEmpty)
                      Container(
                        padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 16),
                        decoration: BoxDecoration(
                          color: isDark ? Colors.grey[900] : Colors.grey[50],
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(color: isDark ? Colors.grey[800]! : Colors.grey[200]!),
                        ),
                        child: Column(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: AppColors.primary.withAlpha(20),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(Icons.restaurant_outlined, size: 28, color: AppColors.primary),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'Belum ada catatan makanan hari ini',
                              style: TextStyle(
                                fontSize: 13, 
                                color: isDark ? Colors.grey[400] : AppColors.textSecondary, 
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      )
                    else
                      ListView.separated(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: todayMeals.length,
                        separatorBuilder: (context, index) => const SizedBox(height: 12),
                        itemBuilder: (context, index) {
                          final entry = todayMeals[index];
                          return Container(
                            decoration: BoxDecoration(
                              color: isDark ? Colors.grey[900] : Colors.white,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: isDark ? Colors.grey[800]! : Colors.grey[200]!),
                            ),
                            child: ListTile(
                              onTap: () => context.go('/history-detail/${entry.id}', extra: entry),
                              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                              leading: Container(
                                height: 40,
                                width: 40,
                                decoration: BoxDecoration(
                                  color: AppColors.primary.withAlpha(20),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: const Icon(Icons.fastfood_rounded, color: AppColors.primary, size: 18),
                              ),
                              title: Text(
                                entry.foodName,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold, 
                                  fontSize: 15, 
                                  color: isDark ? Colors.white : AppColors.textPrimary,
                                ),
                              ),
                              subtitle: Padding(
                                padding: const EdgeInsets.only(top: 4.0),
                                child: Text(
                                  '${entry.calories.toStringAsFixed(0)} kcal  •  ${_formatTime(entry.timestamp)}',
                                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                                ),
                              ),
                              trailing: Text(
                                '${entry.portionGrams.toStringAsFixed(0)} g',
                                style: TextStyle(
                                  color: isDark ? Colors.grey[400] : Colors.grey[600], 
                                  fontWeight: FontWeight.w700, 
                                  fontSize: 13,
                                ),
                              ),
                            ),
                          );
                        },
                      )
                  ] else if (state is DashboardError) ...[
                    Center(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 56),
                        child: Text(
                          state.message, 
                          style: const TextStyle(color: AppColors.dangerRose, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ] else ...[
                    const Center(child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 56),
                      child: Text('Memuat data...'),
                    )),
                  ],
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  String _formatTime(DateTime timestamp) {
    final local = timestamp.toLocal();
    final hour = local.hour.toString().padLeft(2, '0');
    final minute = local.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }
}

class _QuickActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool isDark;

  const _QuickActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 20),
          decoration: BoxDecoration(
            color: isDark ? Colors.grey[900] : Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: isDark ? Colors.grey[800]! : Colors.grey[200]!),
            boxShadow: [
              if (!isDark)
                BoxShadow(
                  color: Colors.grey.withAlpha(10),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                )
            ],
          ),
          child: Column(
            children: [
              CircleAvatar(
                radius: 22,
                backgroundColor: AppColors.primary.withAlpha(15),
                child: Icon(icon, size: 20, color: AppColors.primary),
              ),
              const SizedBox(height: 12),
              Text(
                label,
                style: const TextStyle(
                  fontWeight: FontWeight.bold, 
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}