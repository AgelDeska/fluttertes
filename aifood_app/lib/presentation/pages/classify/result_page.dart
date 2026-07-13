import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:get_it/get_it.dart';
import '../../../core/theme/app_colors.dart';
import '../../../domain/entities/food_item.dart';
import '../../../domain/usecases/history/save_consumption_usecase.dart';
import '../../../domain/repositories/food_repository.dart';

class ResultPage extends StatefulWidget {
  final Map<String, dynamic>? classification;

  const ResultPage({super.key, this.classification});

  @override
  State<ResultPage> createState() => _ResultPageState();
}

class _ResultPageState extends State<ResultPage> {
  final _portionController = TextEditingController(text: '100');
  final _searchController = TextEditingController();
  final _foodRepository = GetIt.instance<FoodRepository>();
  final _saveConsumptionUseCase = GetIt.instance<SaveConsumptionUseCase>();

  bool _isSearching = false;
  bool _isSaving = false;
  int? _selectedFoodId;
  List<FoodItem> _searchResults = [];
  String? _message;
  bool _isSuccessMessage = false;

  @override
  void initState() {
    super.initState();
    final predicted = widget.classification?['className'] as String?;
    if (predicted != null && predicted.isNotEmpty) {
      _searchController.text = predicted;
      _searchFood(predicted);
    }
  }

  @override
  void dispose() {
    _portionController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _searchFood(String query) async {
    if (query.trim().isEmpty) return;
    
    setState(() {
      _isSearching = true;
      _searchResults = [];
      _selectedFoodId = null;
      _message = null;
    });

    final result = await _foodRepository.searchFood(query);
    result.fold(
      (failure) {
        setState(() {
          _message = failure.message;
          _isSuccessMessage = false;
          _isSearching = false;
        });
      },
      (foods) {
        setState(() {
          _searchResults = foods;
          _isSearching = false;
          if (foods.isEmpty) {
            _message = 'Tidak ada makanan yang cocok untuk "$query"';
            _isSuccessMessage = false;
          }
        });
      },
    );
  }

  Future<void> _saveConsumption() async {
    if (_selectedFoodId == null) {
      setState(() {
        _message = 'Silakan pilih item makanan terlebih dahulu';
        _isSuccessMessage = false;
      });
      return;
    }

    setState(() {
      _isSaving = true;
      _message = null;
    });

    final portion = double.tryParse(_portionController.text) ?? 100.0;
    final result = await _saveConsumptionUseCase(
      foodId: _selectedFoodId!,
      portionGrams: portion,
      confidenceScore: (widget.classification?['confidence'] as double?) ?? 0.0,
    );

    result.fold(
      (failure) {
        setState(() {
          _message = failure.message;
          _isSuccessMessage = false;
          _isSaving = false;
        });
      },
      (_) {
        setState(() {
          _isSaving = false;
          _isSuccessMessage = true;
          _message = 'Data konsumsi berhasil disimpan ke riwayat!';
        });
        
        // Memunculkan notifikasi melayang sukses
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Konsumsi makanan berhasil dicatat!'),
            backgroundColor: AppColors.successGreen,
            behavior: SnackBarBehavior.floating,
          ),
        );
        
        // Mengarahkan kembali ke dashboard / history setelah 1.5 detik
        Future.delayed(const Duration(milliseconds: 1500), () {
          if (mounted) context.go('/dashboard');
        });
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final predictions = (widget.classification?['predictions'] as List<dynamic>?) ?? [];
    final className = widget.classification?['className'] as String? ?? 'Tidak Diketahui';
    final confidence = (widget.classification?['confidence'] as double?) ?? 0.0;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Hasil Identifikasi AI', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: isDark ? Colors.white : AppColors.textPrimary,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
          onPressed: () => context.go('/camera'),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Seksi 1: Hasil Utama AI
              Text(
                'Makanan Terdeteksi:',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.grey[500]),
              ),
              const SizedBox(height: 6),
              Text(
                className,
                style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w900, color: AppColors.primary),
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  const Icon(Icons.bolt, color: Colors.amber, size: 18),
                  const SizedBox(width: 4),
                  Text(
                    'Tingkat Akurasi: ${(confidence * 100).toStringAsFixed(1)}%',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: confidence > 0.7 ? AppColors.successGreen : Colors.amber[700],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Alternatif Prediksi Lainnya
              if (predictions.length > 1) ...[
                _buildSectionTitle('Kemungkinan Prediksi Lain'),
                const SizedBox(height: 8),
                Card(
                  elevation: 0,
                  color: isDark ? Colors.grey[900] : Colors.grey[50],
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Column(
                      children: predictions.skip(1).map((item) {
                        final label = item['class'] as String? ?? 'Tidak Diketahui';
                        final score = (item['confidence'] as double?) ?? 0.0;
                        return ListTile(
                          dense: true,
                          title: Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
                          trailing: Text(
                            '${(score * 100).toStringAsFixed(0)}%',
                            style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.grey),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
              ],

              const Divider(height: 32),

              // Seksi 2: Pemetaan ke Database Gizi
              _buildSectionTitle('Verifikasi Data Gizi Database'),
              const SizedBox(height: 12),
              TextFormField(
                controller: _searchController,
                enabled: !_isSearching && !_isSaving,
                decoration: InputDecoration(
                  labelText: 'Cari Nama Label Makanan',
                  prefixIcon: const Icon(Icons.search_rounded),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
                ),
                onFieldSubmitted: _searchFood,
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 48,
                child: ElevatedButton(
                  onPressed: _isSearching || _isSaving ? null : () => _searchFood(_searchController.text),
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

              // Status Pesan Error / Sukses
              if (_message != null) ...[
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(
                    color: _isSuccessMessage ? AppColors.successGreen.withAlpha(25) : AppColors.dangerRose.withAlpha(25),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    _message!,
                    style: TextStyle(
                      color: _isSuccessMessage ? AppColors.successGreen : AppColors.dangerRose,
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 16),
              ],

              // Daftar Hasil Pencarian Database
              if (_searchResults.isNotEmpty) ...[
                _buildSectionTitle('Pilih Varian Makanan Kompatibel'),
                const SizedBox(height: 8),
                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: _searchResults.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 8),
                  itemBuilder: (context, index) {
                    final food = _searchResults[index];
                    final isSelected = _selectedFoodId == food.id;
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
                      child: RadioListTile<int>(
                        value: food.id,
                        groupValue: _selectedFoodId,
                        title: Text(food.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                        subtitle: Text('${food.caloriesPer100g.toStringAsFixed(1)} kcal / 100g', style: const TextStyle(fontSize: 13)),
                        activeColor: AppColors.primary,
                        contentPadding: const EdgeInsets.symmetric(horizontal: 8),
                        onChanged: _isSaving
                            ? null
                            : (value) {
                                setState(() {
                                  _selectedFoodId = value;
                                });
                              },
                      ),
                    );
                  },
                ),
                const SizedBox(height: 24),
              ],

              // Seksi 3: Input Porsi Gram & Simpan
              if (_selectedFoodId != null) ...[
                _buildSectionTitle('Tentukan Porsi Konsumsi'),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _portionController,
                  enabled: !_isSaving,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  decoration: InputDecoration(
                    labelText: 'Berat Porsi',
                    suffixText: 'gram',
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  height: 52,
                  child: ElevatedButton(
                    onPressed: _isSaving ? null : _saveConsumption,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.successGreen,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      elevation: 0,
                    ),
                    child: _isSaving
                        ? const SizedBox(
                            height: 24,
                            width: 24,
                            child: CircularProgressIndicator(strokeWidth: 2.5, valueColor: AlwaysStoppedAnimation<Color>(Colors.white)),
                          )
                        : const Text('Simpan ke Riwayat Kalori', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  ),
                ),
                const SizedBox(height: 12),
              ],

              // Opsi Input Manual alternatif
              TextButton(
                onPressed: _isSaving ? null : () => context.go('/manual-input'),
                child: const Text(
                  'Makanan tidak sesuai? Masukkan manual disini',
                  style: TextStyle(fontWeight: FontWeight.w600, color: AppColors.primary, fontSize: 13),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.bold,
        color: Colors.grey,
        letterSpacing: 0.3,
      ),
    );
  }
}