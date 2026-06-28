import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../bloc/dashboard/dashboard_cubit.dart';
import '../../bloc/dashboard/dashboard_state.dart';
import '../../bloc/profile/profile_cubit.dart';
import '../../bloc/profile/profile_state.dart';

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
    return BlocBuilder<DashboardCubit, DashboardState>(
      builder: (context, state) {
        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              BlocBuilder<ProfileCubit, ProfileState>(
                builder: (context, profileState) {
                  final userName = (profileState is ProfileLoaded)
                      ? profileState.profile['name'] as String? ?? 'User'
                      : 'User';
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Hallo, $userName', style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      const Text('Lihat progress nutrisi hari ini', style: TextStyle(fontSize: 16, color: Colors.grey)),
                    ],
                  );
                },
              ),
              const SizedBox(height: 24),
              if (state is DashboardLoading || state is DashboardInitial)
                const Center(child: CircularProgressIndicator())
              else if (state is DashboardLoaded) ...[
                Card(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  elevation: 2,
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Kalori Hari Ini', style: TextStyle(fontSize: 16, color: Colors.grey)),
                        const SizedBox(height: 12),
                        Text('${state.totalCalories.toStringAsFixed(0)} kcal', style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 16),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: state.nutrition.entries.map((entry) {
                            return Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(entry.key, style: const TextStyle(color: Colors.grey)),
                                  const SizedBox(height: 4),
                                  Text('${entry.value.toStringAsFixed(0)} g', style: const TextStyle(fontWeight: FontWeight.bold)),
                                ],
                              ),
                            );
                          }).toList(),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                const Text('Quick Actions', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
                Row(
                  children: [
                    _QuickActionButton(
                      icon: Icons.camera_alt,
                      label: 'Classify',
                      onTap: () => context.go('/camera'),
                    ),
                    const SizedBox(width: 12),
                    _QuickActionButton(
                      icon: Icons.history,
                      label: 'History',
                      onTap: () => context.go('/history'),
                    ),
                    const SizedBox(width: 12),
                    _QuickActionButton(
                      icon: Icons.person,
                      label: 'Profile',
                      onTap: () => context.go('/profile'),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                const Text('Recent Meals', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
                if (state.recentMeals.isEmpty)
                  const Text('Belum ada catatan makanan hari ini')
                else
                  ...state.recentMeals.map((entry) => Card(
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                        elevation: 1,
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        child: ListTile(
                          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                          title: Text(entry.foodName, style: const TextStyle(fontWeight: FontWeight.bold)),
                          subtitle: Text('${entry.calories.toStringAsFixed(0)} kcal • ${_formatTime(entry.timestamp)}'),
                          trailing: Text('${entry.portionGrams.toStringAsFixed(0)} g', style: const TextStyle(color: Colors.grey)),
                          onTap: () => context.go('/history-detail/${entry.id}', extra: entry),
                        ),
                      ))
              ] else if (state is DashboardError) ...[
                Center(child: Text(state.message)),
              ] else ...[
                const Center(child: Text('Memuat data...')),
              ],
            ],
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

  const _QuickActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: Column(
            children: [
              Icon(icon, size: 28, color: Theme.of(context).colorScheme.primary),
              const SizedBox(height: 8),
              Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
        ),
      ),
    );
  }
}
