import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../domain/entities/food_item.dart';
import '../../../domain/repositories/food_repository.dart';
import '../../bloc/nutrition/nutrition_cubit.dart';
import '../../bloc/nutrition/nutrition_state.dart';

class NutritionResultPage extends StatefulWidget {
  const NutritionResultPage({super.key});

  @override
  State<NutritionResultPage> createState() => _NutritionResultPageState();
}

class _NutritionResultPageState extends State<NutritionResultPage> {
  final _queryController = TextEditingController();
  final _portionController = TextEditingController(text: '100');
  final _foodRepository = GetIt.instance<FoodRepository>();

  bool _isSearching = false;
  String? _message;
  List<FoodItem> _searchResults = [];
  FoodItem? _selectedFood;

  @override
  void dispose() {
    _queryController.dispose();
    _portionController.dispose();
    super.dispose();
  }

  Future<void> _searchFood(String query) async {
    if (query.trim().isEmpty) {
      setState(() {
        _message = 'Silakan masukkan nama makanan terlebih dahulu';
      });
      return;
    }

    setState(() {
      _isSearching = true;
      _message = null;
      _searchResults = [];
      _selectedFood = null;
    });

    final result = await _foodRepository.searchFood(query);
    result.fold(
      (failure) {
        setState(() {
          _message = failure.message;
          _isSearching = false;
        });
      },
      (foods) {
        setState(() {
          _searchResults = foods;
          _isSearching = false;
          if (foods.isEmpty) {
            _message = 'Tidak ada item makanan ditemukan untuk "$query".';
          }
        });
      },
    );
  }

  Future<void> _estimateCalories() async {
    if (_selectedFood == null) {
      setState(() {
        _message = 'Silakan pilih item makanan terlebih dahulu';
      });
      return;
    }

    final portion = double.tryParse(_portionController.text) ?? 100.0;
    context.read<NutritionCubit>().estimateCalories(_selectedFood!.id, portion);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Estimasi Gizi', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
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
              Text(
                'Cari makanan untuk kalkulasi estimasi gizi',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: isDark ? Colors.grey[300] : AppColors.textPrimary),
              ),
              const SizedBox(height: 12),

              // Kolom Input Pencarian Makanan
              TextFormField(
                controller: _queryController,
                enabled: !_isSearching,
                decoration: InputDecoration(
                  labelText: 'Nama Makanan',
                  prefixIcon: const Icon(Icons.search_rounded),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
                ),
                onFieldSubmitted: _searchFood,
              ),
              const SizedBox(height: 12),

              // Tombol Cari Makanan
              SizedBox(
                height: 48,
                child: ElevatedButton(
                  onPressed: _isSearching ? null : () => _searchFood(_queryController.text),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    elevation: 0,
                  ),
                  child: _isSearching
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(strokeWidth: 2, valueColor: AlwaysStoppedAnimation<Color>(Colors.white)),
                        )
                      : const Text('Cari Makanan', style: TextStyle(fontWeight: FontWeight.bold)),
                ),
              ),
              const SizedBox(height: 16),

              // Penanganan Status Pesan Info / Error
              if (_message != null) ...[
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(
                    color: AppColors.dangerRose.withAlpha(25),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    _message!,
                    style: const TextStyle(color: AppColors.dangerRose, fontWeight: FontWeight.w600, fontSize: 13),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 16),
              ],

              // FIX: Mengganti komponen ilegal RadioGroup dengan ListView murni yang reaktif
              if (_searchResults.isNotEmpty) ...[
                Text(
                  'Pilih Varian Makanan Kompatibel',
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Colors.grey[500]),
                ),
                const SizedBox(height: 8),
                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: _searchResults.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 8),
                  itemBuilder: (context, index) {
                    final food = _searchResults[index];
                    final isSelected = _selectedFood?.id == food.id;
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: isSelected ? AppColors.primary : (isDark ? Colors.grey[800]! : Colors.grey[300]!),
                          width: isSelected ? 2 : 1,
                        ),
                        color: isSelected ? AppColors.primary.withAlpha(15) : Colors.transparent,
                      ),
                      child: RadioListTile<FoodItem>(
                        value: food,
                        groupValue: _selectedFood,
                        title: Text(food.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                        subtitle: Text('${food.caloriesPer100g.toStringAsFixed(1)} kcal / 100g', style: const TextStyle(fontSize: 13)),
                        activeColor: AppColors.primary,
                        contentPadding: const EdgeInsets.symmetric(horizontal: 8),
                        onChanged: (value) {
                          setState(() {
                            _selectedFood = value;
                          });
                        },
                      ),
                    );
                  },
                ),
                const SizedBox(height: 20),
              ],

              // Form Penentuan Berat Porsi Gram & Estimasi
              if (_selectedFood != null) ...[
                Card(
                  margin: EdgeInsets.zero,
                  elevation: 0,
                  color: isDark ? Colors.grey[950] : Colors.grey[50],
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                    side: BorderSide(color: isDark ? Colors.grey[900]! : Colors.grey[200]!),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          'Item Terpilih: ${_selectedFood!.name}',
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: AppColors.primary),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Dasar Kalori: ${_selectedFood!.caloriesPer100g.toStringAsFixed(1)} kcal / 100g',
                          style: const TextStyle(fontSize: 13, color: Colors.grey),
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: _portionController,
                          keyboardType: const TextInputType.numberWithOptions(decimal: true),
                          decoration: InputDecoration(
                            labelText: 'Berat Porsi',
                            suffixText: 'gram',
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
                          ),
                        ),
                        const SizedBox(height: 16),
                        SizedBox(
                          height: 48,
                          child: ElevatedButton(
                            onPressed: _estimateCalories,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primary,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                              elevation: 0,
                            ),
                            child: const Text('Hitung Estimasi Nutrisi', style: TextStyle(fontWeight: FontWeight.bold)),
                          ),
                        ),
                        const SizedBox(height: 10),
                        OutlinedButton.icon(
                          onPressed: () => context.push('/recommendation'),
                          icon: const Icon(Icons.lightbulb_outline_rounded, size: 18),
                          label: const Text('Lihat Rekomendasi Gizi', style: TextStyle(fontWeight: FontWeight.bold)),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: isDark ? Colors.amber[300] : Colors.amber[800],
                            side: BorderSide(color: isDark ? Colors.amber[400]! : Colors.amber[700]!),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
              ],

              // Output Hasil Kalkulasi dari BLoC NutritionCubit
              BlocBuilder<NutritionCubit, NutritionState>(
                builder: (context, state) {
                  if (state is NutritionLoading) {
                    return const Padding(
                      padding: EdgeInsets.symmetric(vertical: 16),
                      child: Center(child: CircularProgressIndicator(valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary))),
                    );
                  }
                  if (state is NutritionError) {
                    return Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(color: AppColors.dangerRose.withAlpha(25), borderRadius: BorderRadius.circular(12)),
                      child: Text(state.message, style: const TextStyle(color: AppColors.dangerRose, fontWeight: FontWeight.w600)),
                    );
                  }
                  if (state is NutritionSuccess) {
                    final calories = state.nutritionData['calories'] as double?;
                    final protein = state.nutritionData['protein'] as double?;
                    return Card(
                      elevation: 0,
                      color: AppColors.successGreen.withAlpha(15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                        side: const BorderSide(color: AppColors.successGreen, width: 1.5),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(20.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Row(
                              children: [
                                Icon(Icons.analytics_rounded, color: AppColors.successGreen),
                                SizedBox(width: 8),
                                Text(
                                  'Hasil Analisis Gizi Porsi',
                                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: AppColors.successGreen),
                                ),
                              ],
                            ),
                            const Divider(height: 24, color: AppColors.successGreen),
                            if (calories != null) ...[
                              _buildNutritionRow('Total Energi (Kalori):', '${calories.toStringAsFixed(1)} kcal'),
                              const SizedBox(height: 8),
                            ],
                            if (protein != null) ...[
                              _buildNutritionRow('Kandungan Protein:', '${protein.toStringAsFixed(1)} g'),
                            ],
                            if (calories == null && protein == null)
                              const Text('Data rincian komponen makro gizi tidak tersedia.', style: TextStyle(fontStyle: FontStyle.italic)),
                          ],
                        ),
                      ),
                    );
                  }
                  return const SizedBox.shrink();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNutritionRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 14)),
        Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: AppColors.successGreen)),
      ],
    );
  }
}