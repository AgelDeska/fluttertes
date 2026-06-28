import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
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
    return Scaffold(
      appBar: AppBar(
        title: const Text('History'),
        centerTitle: false,
      ),
      body: SafeArea(
        child: BlocBuilder<HistoryCubit, HistoryState>(
          builder: (context, state) {
            if (state is HistoryLoading || state is HistoryInitial) {
              return const Center(child: CircularProgressIndicator());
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
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('History', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    const Text('Overview konsumsi terakhir', style: TextStyle(color: Colors.grey)),
                    const SizedBox(height: 16),
                    TextField(
                      controller: _searchController,
                      decoration: InputDecoration(
                        hintText: 'Cari makanan atau kalori...',
                        prefixIcon: const Icon(Icons.search),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text('Filter waktu', style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: _periodLabels.entries.map((entry) {
                        final key = entry.key;
                        return ChoiceChip(
                          label: Text(entry.value),
                          selected: _selectedPeriod == key,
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
                    Card(
                      elevation: 1,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Overview', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                            const SizedBox(height: 12),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                _OverviewTile(label: 'Kalori', value: '${totalCalories.toStringAsFixed(0)} kcal'),
                                _OverviewTile(label: 'Protein', value: '${totalProtein.toStringAsFixed(0)} g'),
                                _OverviewTile(label: 'Lemak', value: '${totalFat.toStringAsFixed(0)} g'),
                              ],
                            ),
                            const SizedBox(height: 12),
                            _OverviewTile(label: 'Karbo', value: '${totalCarbs.toStringAsFixed(0)} g'),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Expanded(
                      child: filteredHistory.isEmpty
                          ? const Center(child: Text('Tidak ada catatan yang cocok'))
                          : ListView.separated(
                              itemCount: filteredHistory.length,
                              separatorBuilder: (context, index) => const Divider(height: 0),
                              itemBuilder: (context, index) {
                                final entry = filteredHistory[index];
                                return ListTile(
                                  contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
                                  title: Text(entry.foodName, style: const TextStyle(fontWeight: FontWeight.bold)),
                                  subtitle: Text('${entry.calories.toStringAsFixed(0)} kcal • ${_formatTime(entry.timestamp)}'),
                                  trailing: Text('${entry.portionGrams.toStringAsFixed(0)} g', style: const TextStyle(color: Colors.grey)),
                                  onTap: () => context.go('/history-detail/${entry.id}', extra: entry),
                                );
                              },
                            ),
                    ),
                  ],
                ),
              );
            }
            if (state is HistoryError) {
              return Center(child: Text(state.message));
            }
            return const Center(child: Text('Error loading history'));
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

  const _OverviewTile({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey)),
          const SizedBox(height: 6),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        ],
      ),
    );
  }
}
