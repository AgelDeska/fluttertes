import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../bloc/history/history_cubit.dart';
import '../../bloc/history/history_state.dart';

class HistoryPage extends StatefulWidget {
  const HistoryPage({super.key});

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  String _selectedPeriod = 'all';

  static const Map<String, String> _periodLabels = {
    'today': 'Hari ini',
    'week': 'Minggu',
    'month': 'Bulan',
    'year': 'Tahun',
    'all': 'Semua',
  };

  @override
  void initState() {
    super.initState();
    _loadHistory();
    _searchController.addListener(() {
      setState(() => _searchQuery = _searchController.text.toLowerCase());
    });
  }

  void _loadHistory() {
    final period = _selectedPeriod == 'all' ? null : _selectedPeriod;
    context.read<HistoryCubit>().getHistory(period: period);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Riwayat Gizi', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: isDark ? Colors.white : AppColors.textPrimary,
      ),
      body: SafeArea(
        child: BlocBuilder<HistoryCubit, HistoryState>(
          builder: (context, state) {
            if (state is HistoryLoading || state is HistoryInitial) {
              return const Center(
                child: CircularProgressIndicator(valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary)),
              );
            }
            if (state is HistoryLoaded) {
              final history = state.history;
              final filteredHistory = history.where((entry) {
                final text = '${entry.foodName} ${entry.calories}'.toLowerCase();
                return text.contains(_searchQuery);
              }).toList();

              final totalCalories = history.fold<double>(0.0, (sum, item) => sum + item.calories);
              final totalProtein = history.fold<double>(0.0, (sum, item) => sum + item.protein);
              final totalFat = history.fold<double>(0.0, (sum, item) => sum + item.fat);
              final totalCarbs = history.fold<double>(0.0, (sum, item) => sum + item.carbs);

              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Sesi Tajuk Utama
                    Text(
                      'Ringkasan Konsumsi',
                      style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: isDark ? Colors.white : AppColors.textPrimary),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Pantau akumulasi nutrisi yang sudah masuk ke tubuh Anda.',
                      style: TextStyle(fontSize: 13, color: isDark ? Colors.grey[400] : AppColors.textSecondary),
                    ),
                    const SizedBox(height: 20),

                    // Kotak Input Pencarian
                    TextField(
                      controller: _searchController,
                      decoration: InputDecoration(
                        hintText: 'Cari makanan atau energi kalori...',
                        prefixIcon: const Icon(Icons.search_rounded),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
                        contentPadding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Filter Berbasis Chip Waktu
                    Text(
                      'Filter Rentang Waktu',
                      style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Colors.grey[500]),
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: _periodLabels.entries.map((entry) {
                        final key = entry.key;
                        final isSelected = _selectedPeriod == key;
                        return ChoiceChip(
                          label: Text(entry.value, style: TextStyle(fontWeight: isSelected ? FontWeight.bold : FontWeight.normal)),
                          selected: isSelected,
                          selectedColor: AppColors.primary.withAlpha(40),
                          checkmarkColor: AppColors.primary,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          onSelected: (selected) {
                            if (selected) {
                              setState(() {
                                _selectedPeriod = key;
                              });
                              _loadHistory();
                            }
                          },
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 20),

                    // Kartu Indikator Ringkasan Zat Gizi Makro
                    Card(
                      elevation: 0,
                      color: isDark ? Colors.grey[900] : Colors.grey[50],
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                        side: BorderSide(color: isDark ? Colors.grey[800]! : Colors.grey[200]!),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Row(
                              children: [
                                Icon(Icons.analytics_rounded, size: 18, color: AppColors.primary),
                                SizedBox(width: 8),
                                Text('Total Nutrisi Terakumulasi', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                              ],
                            ),
                            const Divider(height: 24),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                _OverviewTile(label: 'Kalori', value: '${totalCalories.toStringAsFixed(0)} kcal', color: AppColors.primary),
                                _OverviewTile(label: 'Protein', value: '${totalProtein.toStringAsFixed(1)} g', color: AppColors.successGreen),
                                _OverviewTile(label: 'Lemak', value: '${totalFat.toStringAsFixed(1)} g', color: Colors.amber[700]!),
                                _OverviewTile(label: 'Karbo', value: '${totalCarbs.toStringAsFixed(1)} g', color: Colors.deepOrange),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Bagian Daftar Riwayat Item Makanan
                    Text(
                      'Daftar Konsumsi Gizi',
                      style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Colors.grey[500]),
                    ),
                    const SizedBox(height: 10),
                    Expanded(
                      child: filteredHistory.isEmpty
                          ? Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.no_food_rounded, size: 48, color: isDark ? Colors.grey[800] : Colors.grey[300]),
                                  const SizedBox(height: 10),
                                  Text(
                                    'Tidak ada catatan makanan yang cocok',
                                    style: TextStyle(fontSize: 13, color: isDark ? Colors.grey[500] : AppColors.textSecondary),
                                  ),
                                ],
                              ),
                            )
                          : ListView.separated(
                              physics: const BouncingScrollPhysics(),
                              itemCount: filteredHistory.length,
                              separatorBuilder: (_, __) => const SizedBox(height: 10),
                              itemBuilder: (context, index) {
                                final entry = filteredHistory[index];
                                return Container(
                                  decoration: BoxDecoration(
                                    color: isDark ? Colors.grey[950] : Colors.white,
                                    borderRadius: BorderRadius.circular(16),
                                    border: Border.all(color: isDark ? Colors.grey[900]! : Colors.grey[200]!),
                                  ),
                                  child: ListTile(
                                    contentPadding: const EdgeInsets.symmetric(vertical: 4, horizontal: 16),
                                    title: Text(entry.foodName, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                                    subtitle: Row(
                                      children: [
                                        Text(
                                          '${entry.calories.toStringAsFixed(0)} kcal',
                                          style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold, fontSize: 13),
                                        ),
                                        Text(
                                          '  •  ${_formatTime(entry.timestamp)}',
                                          style: const TextStyle(color: Colors.grey, fontSize: 12),
                                        ),
                                      ],
                                    ),
                                    trailing: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          '${entry.portionGrams.toStringAsFixed(0)} g',
                                          style: TextStyle(color: isDark ? Colors.grey[400] : AppColors.textSecondary, fontWeight: FontWeight.w600, fontSize: 13),
                                        ),
                                        const SizedBox(width: 6),
                                        IconButton(
                                          icon: const Icon(Icons.delete_outline_rounded, color: AppColors.dangerRose, size: 20),
                                          onPressed: () async {
                                            final historyCubit = context.read<HistoryCubit>();
                                            final confirmed = await showDialog<bool>(
                                              context: context,
                                              builder: (context) => AlertDialog(
                                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                                                title: const Text('Hapus Catatan', style: TextStyle(fontWeight: FontWeight.bold)),
                                                content: const Text('Apakah Anda yakin ingin menghapus catatan makanan ini dari riwayat gizi harian?'),
                                                actions: [
                                                  TextButton(
                                                    onPressed: () => Navigator.of(context).pop(false),
                                                    child: const Text('Batal', style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
                                                  ),
                                                  TextButton(
                                                    onPressed: () => Navigator.of(context).pop(true),
                                                    child: const Text('Hapus', style: TextStyle(color: AppColors.dangerRose, fontWeight: FontWeight.bold)),
                                                  ),
                                                ],
                                              ),
                                            );

                                            if (confirmed != true) return;
                                            await historyCubit.deleteHistory(entry.id);
                                          },
                                        ),
                                      ],
                                    ),
                                    onTap: () => context.goNamed(
                                      'history-detail',
                                      pathParameters: {'id': entry.id.toString()},
                                      extra: entry,
                                    ),
                                  ),
                                );
                              },
                            ),
                    ),
                  ],
                ),
              );
            }
            if (state is HistoryError) {
              return Center(child: Text(state.message, style: const TextStyle(color: AppColors.dangerRose)));
            }
            return const Center(child: Text('Gagal memuat data riwayat gizi'));
          },
        ),
      ),
    );
  }

  String _formatTime(DateTime timestamp) {
    final local = timestamp.toLocal();
    final hour = local.hour.toString().padLeft(2, '0');
    final minute = local.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }
}

class _OverviewTile extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _OverviewTile({required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(fontWeight: FontWeight.w900, fontSize: 14, color: color),
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}