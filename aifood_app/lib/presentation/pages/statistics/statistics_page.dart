import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../bloc/statistics/statistics_cubit.dart';
import '../../bloc/statistics/statistics_state.dart';

class StatisticsPage extends StatefulWidget {
  const StatisticsPage({super.key});

  @override
  State<StatisticsPage> createState() => _StatisticsPageState();
}

class _StatisticsPageState extends State<StatisticsPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<StatisticsCubit>().getStatistics();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Statistics')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: BlocBuilder<StatisticsCubit, StatisticsState>(
          builder: (context, state) {
            if (state is StatisticsLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is StatisticsError) {
              return Center(child: Text(state.message));
            }

            if (state is StatisticsLoaded) {
              final stats = state.stats;
              final totalCalories = stats['total_calories'] ?? stats['totalCalories'];
              final averageCalories = stats['average_calories'] ?? stats['averageCalories'];
              final totalProtein = stats['total_protein'] ?? stats['totalProtein'];
              final totalFat = stats['total_fat'] ?? stats['totalFat'];
              final totalCarbs = stats['total_carbs'] ?? stats['totalCarbs'];
              final topFoods = stats['top_foods'] as List<dynamic>? ?? [];

              return ListView(
                children: [
                  _StatisticsCard(
                    title: 'Total Calories',
                    value: totalCalories?.toString() ?? '-',
                  ),
                  _StatisticsCard(
                    title: 'Average Calories',
                    value: averageCalories?.toString() ?? '-',
                  ),
                  _StatisticsCard(
                    title: 'Protein',
                    value: totalProtein?.toString() ?? '-',
                  ),
                  _StatisticsCard(
                    title: 'Fat',
                    value: totalFat?.toString() ?? '-',
                  ),
                  _StatisticsCard(
                    title: 'Carbs',
                    value: totalCarbs?.toString() ?? '-',
                  ),
                  const SizedBox(height: 16),
                  const Text('Top Foods', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  if (topFoods.isEmpty)
                    const Text('No top foods available yet.')
                  else
                    ...topFoods.map((item) {
                      final itemMap = item is Map ? Map<String, dynamic>.from(item) : <String, dynamic>{};
                      return ListTile(
                        title: Text(itemMap['name']?.toString() ?? 'Unknown'),
                        subtitle: Text('Calories: ${itemMap['calories'] ?? itemMap['calorie'] ?? '-'}'),
                      );
                    }),
                ],
              );
            }

            return const Center(child: Text('No statistics available.'));
          },
        ),
      ),
    );
  }
}

class _StatisticsCard extends StatelessWidget {
  final String title;
  final String value;

  const _StatisticsCard({
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
            Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}
