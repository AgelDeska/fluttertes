import 'package:flutter/material.dart';

class StatChart extends StatelessWidget {
  final List<double> weeklyCalories; // Harus berisi 7 data angka kalori [Mon, Tue, Wed, ... Sun]
  final double targetCalorie;

  const StatChart({
    super.key,
    required this.weeklyCalories,
    required this.targetCalorie,
  });

  @override
  Widget build(BuildContext context) {
    final days = ['Sen', 'Sel', 'Rab', 'Kam', 'Jum', 'Sab', 'Min'];
    
    // Cari nilai tertinggi untuk kalkulasi tinggi proporsional grafik
    double maxVal = weeklyCalories.isNotEmpty 
        ? weeklyCalories.reduce((a, b) => a > b ? a : b) 
        : 0;
    if (maxVal < targetCalorie) maxVal = targetCalorie;
    if (maxVal == 0) maxVal = 2000; // Fallback jika kosong

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: List.generate(weeklyCalories.length, (index) {
          final cal = weeklyCalories[index];
          // Hitung rasio tinggi bar (maksimal tinggi 140px)
          final barHeight = (cal / maxVal) * 140;
          final isOverTarget = cal > targetCalorie;

          return Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              // Angka kecil kalori di atas bar
              Text(
                cal > 0 ? cal.toStringAsFixed(0) : '-',
                style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 6),
              
              // Batang Grafik
              Container(
                width: 28,
                height: barHeight < 8 ? 8 : barHeight, // Minimal tinggi agar tetap terlihat melengkung
                decoration: BoxDecoration(
                  color: isOverTarget 
                      ? const Color(0xFFF43F5E) // Merah jika overeating
                      : const Color(0xFF14B8A6), // Teal jika aman
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              const SizedBox(height: 8),
              
              // Label Hari
              Text(
                days[index],
                style: TextStyle(fontSize: 12, color: Colors.grey[500], fontWeight: FontWeight.w500),
              ),
            ],
          );
        }),
      ),
    );
  }
}