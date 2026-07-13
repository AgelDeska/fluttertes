import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../bloc/nutrition/nutrition_cubit.dart';
import '../../bloc/nutrition/nutrition_state.dart';

class RecommendationPage extends StatelessWidget {
  const RecommendationPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Rekomendasi Gizi', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: isDark ? Colors.white : AppColors.textPrimary,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
          onPressed: () => context.pop(),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Header Judul Halaman
              Text(
                'Rekomendasi Nutrisi Harian Anda',
                style: TextStyle(
                  fontSize: 20, 
                  fontWeight: FontWeight.w900, 
                  color: isDark ? Colors.white : AppColors.textPrimary,
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Dapatkan kalkulasi target kebutuhan kalori dan zat gizi makro berdasarkan profil tubuh Anda.',
                style: TextStyle(
                  fontSize: 13, 
                  color: isDark ? Colors.grey[400] : AppColors.textSecondary,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 20),

              // Tombol Muat Rekomendasi Gizi
              SizedBox(
                height: 48,
                child: ElevatedButton.icon(
                  onPressed: () => context.read<NutritionCubit>().getRecommendation(),
                  icon: const Icon(Icons.refresh_rounded, size: 20),
                  label: const Text('Muat Rekomendasi Profil', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    elevation: 0,
                  ),
                ),
              ),
              const SizedBox(height: 28),

              // Blok Pemantau State Gizi dari Cubit
              BlocBuilder<NutritionCubit, NutritionState>(
                builder: (context, state) {
                  if (state is NutritionLoading) {
                    return const Padding(
                      padding: EdgeInsets.symmetric(vertical: 40),
                      child: Center(child: CircularProgressIndicator(valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary))),
                    );
                  }
                  
                  if (state is NutritionError) {
                    return Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.dangerRose.withAlpha(25),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Text(
                        state.message, 
                        style: const TextStyle(color: AppColors.dangerRose, fontWeight: FontWeight.w600, fontSize: 13),
                        textAlign: TextAlign.center,
                      ),
                    );
                  }
                  
                  if (state is NutritionSuccess) {
                    final recommendation = state.nutritionData;
                    if (recommendation.isEmpty || !recommendation.containsKey('status')) {
                      return _buildEmptyState(isDark);
                    }

                    final akg = recommendation['akg'] as Map<String, dynamic>?;
                    final statusText = recommendation['status']?.toString() ?? '-';
                    final adviceText = recommendation['advice']?.toString();

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // Status Status Kesehatan (BMI / Angka Gizi)
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: isDark ? Colors.grey[900] : Colors.grey[50],
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: isDark ? Colors.grey[800]! : Colors.grey[200]!),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  const Icon(Icons.assignment_ind_rounded, color: AppColors.primary, size: 20),
                                  const SizedBox(width: 8),
                                  Text(
                                    'Status Kesehatan: $statusText',
                                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                                  ),
                                ],
                              ),
                              if (recommendation['message'] != null) ...[
                                const SizedBox(height: 8),
                                Text(
                                  recommendation['message'],
                                  style: TextStyle(fontSize: 13, color: isDark ? Colors.grey[400] : AppColors.textSecondary, height: 1.4),
                                ),
                              ],
                            ],
                          ),
                        ),
                        const SizedBox(height: 24),

                        // Section Judul AKG Harian
                        Text(
                          'Kebutuhan Zat Gizi Makro Harian (AKG)',
                          style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Colors.grey[500]),
                        ),
                        const SizedBox(height: 12),

                        // Tampilan Grid Kartu Komponen AKG Gizi Makro
                        if (akg != null) ...[
                          GridView.count(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            crossAxisCount: 2,
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 12,
                            childAspectRatio: 1.4,
                            children: [
                              _buildMacroCard(
                                title: 'Energi / Kalori',
                                value: '${akg['kalori']?.toStringAsFixed(0) ?? '-'}',
                                unit: 'kcal',
                                color: AppColors.primary,
                                icon: Icons.local_fire_department_rounded,
                                isDark: isDark,
                              ),
                              _buildMacroCard(
                                title: 'Protein',
                                value: '${akg['protein']?.toStringAsFixed(0) ?? '-'}',
                                unit: 'gram',
                                color: AppColors.successGreen,
                                icon: Icons.fitness_center_rounded,
                                isDark: isDark,
                              ),
                              _buildMacroCard(
                                title: 'Lemak Harian',
                                value: '${akg['lemak']?.toStringAsFixed(0) ?? '-'}',
                                unit: 'gram',
                                color: Colors.amber[700]!,
                                icon: Icons.opacity_rounded,
                                isDark: isDark,
                              ),
                              _buildMacroCard(
                                title: 'Karbohidrat',
                                value: '${akg['karbohidrat']?.toStringAsFixed(0) ?? '-'}',
                                unit: 'gram',
                                color: Colors.deepOrange,
                                icon: Icons.breakfast_dining_rounded,
                                isDark: isDark,
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                        ],

                        // Kartu Nasihat / Edukasi Tambahan AI
                        if (adviceText != null && adviceText.isNotEmpty) ...[
                          Card(
                            margin: EdgeInsets.zero,
                            elevation: 0,
                            color: AppColors.successGreen.withAlpha(15),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                              side: const BorderSide(color: AppColors.successGreen, width: 1.2),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Icon(Icons.lightbulb_rounded, color: AppColors.successGreen, size: 22),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        const Text(
                                          'Saran Pendukung Gizi',
                                          style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.successGreen, fontSize: 14),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          adviceText,
                                          style: TextStyle(
                                            fontSize: 13, 
                                            color: isDark ? Colors.grey[300] : Colors.grey[800], 
                                            height: 1.45
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ],
                    );
                  }

                  return _buildEmptyState(isDark);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Komponen Helper untuk Kotak Widget Kosong Awal
  Widget _buildEmptyState(bool isDark) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 48, horizontal: 16),
      child: Center(
        child: Column(
          children: [
            Icon(Icons.analytics_outlined, size: 64, color: isDark ? Colors.grey[700] : Colors.grey[300]),
            const SizedBox(height: 12),
            Text(
              'Tekan tombol di atas untuk memuat rincian rekomendasi kecukupan gizi khusus berdasarkan profil akun Anda.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 13, color: isDark ? Colors.grey[500] : AppColors.textSecondary, height: 1.45),
            ),
          ],
        ),
      ),
    );
  }

  // Komponen Helper untuk Pembuatan Kartu Zat Gizi Makro (Grid)
  Widget _buildMacroCard({
    required String title,
    required String value,
    required String unit,
    required Color color,
    required IconData icon,
    required bool isDark,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: isDark ? Colors.grey[900] : Colors.grey[50],
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: isDark ? Colors.grey[800]! : Colors.grey[200]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: isDark ? Colors.grey[400] : AppColors.textSecondary),
              ),
              Icon(icon, color: color, size: 18),
            ],
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                value,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: color),
              ),
              const SizedBox(width: 4),
              Text(
                unit,
                style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: isDark ? Colors.grey[500] : Colors.grey[600]),
              ),
            ],
          ),
        ],
      ),
    );
  }
}