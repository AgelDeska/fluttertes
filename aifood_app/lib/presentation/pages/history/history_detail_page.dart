import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../core/theme/app_colors.dart';
import '../../../domain/entities/consumption_entry.dart';

class HistoryDetailPage extends StatelessWidget {
  final ConsumptionEntry? entry;
  
  const HistoryDetailPage({super.key, this.entry});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // Penanganan jika data riwayat kosong / tidak ditemukan
    if (entry == null) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Detail Riwayat', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          centerTitle: true,
          elevation: 0,
        ),
        body: const Center(
          child: Text(
            'Detail catatan riwayat gizi tidak tersedia.',
            style: TextStyle(color: Colors.grey, fontSize: 14),
          ),
        ),
      );
    }

    // Format tanggal Indonesia (Contoh: Senin, 29 Juni 2026 - 13:45)
    final formattedDate = DateFormat('EEEE, d MMMM yyyy - HH:mm', 'id_ID').format(entry!.timestamp.toLocal());

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Riwayat Gizi', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: isDark ? Colors.white : AppColors.textPrimary,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Wadah Gambar / Ikon Representasi Makanan yang Premium
              Container(
                width: double.infinity,
                height: 180,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: isDark 
                        ? [Colors.grey[900]!, Colors.grey[850]!] 
                        : [AppColors.primary.withAlpha(20), AppColors.primary.withAlpha(40)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: isDark ? Colors.grey[800]! : AppColors.primary.withAlpha(30)),
                ),
                child: Icon(
                  Icons.fastfood_rounded, 
                  size: 72, 
                  color: isDark ? Colors.grey[400] : AppColors.primary,
                ),
              ),
              const SizedBox(height: 24),

              // Nama Makanan & Berat Porsi
              Text(
                entry!.foodName, 
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: isDark ? Colors.white : AppColors.textPrimary),
              ),
              const SizedBox(height: 4),
              Text(
                'Porsi Konsumsi: ${entry!.portionGrams.toStringAsFixed(0)} gram',
                style: const TextStyle(color: Colors.grey, fontSize: 14, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 24),

              // Section Informasi Gizi Makro
              Text(
                'Rincian Kandungan Nutrisi',
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Colors.grey[500]),
              ),
              const SizedBox(height: 12),

              // Pembungkus Item Indikator Gizi
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: isDark ? Colors.grey[900] : Colors.grey[50],
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: isDark ? Colors.grey[800]! : Colors.grey[200]!),
                ),
                child: Column(
                  children: [
                    _buildNutritionItem(
                      label: 'Energi / Kalori', 
                      value: '${entry!.calories.toStringAsFixed(0)} kcal', 
                      color: AppColors.primary,
                      icon: Icons.local_fire_department_rounded,
                    ),
                    const Divider(height: 20),
                    _buildNutritionItem(
                      label: 'Protein', 
                      value: '${entry!.protein.toStringAsFixed(1)} g', 
                      color: AppColors.successGreen,
                      icon: Icons.fitness_center_rounded,
                    ),
                    const Divider(height: 20),
                    _buildNutritionItem(
                      label: 'Lemak', 
                      value: '${entry!.fat.toStringAsFixed(1)} g', 
                      color: Colors.amber[700]!,
                      icon: Icons.opacity_rounded,
                    ),
                    const Divider(height: 20),
                    _buildNutritionItem(
                      label: 'Karbohidrat', 
                      value: '${entry!.carbs.toStringAsFixed(1)} g', 
                      color: Colors.deepOrange,
                      icon: Icons.breakfast_dining_rounded,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 28),

              // Footer Penanda Waktu Log Masuk Konsumsi
              Row(
                children: [
                  Icon(Icons.access_time_filled_rounded, size: 16, color: Colors.grey[500]),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      'Dicatat pada: $formattedDate', 
                      style: TextStyle(color: Colors.grey[500], fontSize: 12, fontWeight: FontWeight.w500),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Widget Pembantu Baris Komponen Riwayat Gizi
  Widget _buildNutritionItem({
    required String label, 
    required String value, 
    required Color color,
    required IconData icon,
  }) {
    return Row(
      children: [
        Icon(icon, color: color, size: 20),
        const SizedBox(width: 10),
        Text(
          label, 
          style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 14),
        ),
        const Spacer(),
        Text(
          value, 
          style: TextStyle(fontWeight: FontWeight.w900, fontSize: 15, color: color),
        ),
      ],
    );
  }
}