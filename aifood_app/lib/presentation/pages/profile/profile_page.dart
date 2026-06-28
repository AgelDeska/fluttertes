import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../bloc/profile/profile_cubit.dart';
import '../../bloc/profile/profile_state.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  @override
  void initState() {
    super.initState();
    context.read<ProfileCubit>().getProfile();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProfileCubit, ProfileState>(
      listener: (context, state) {
        if (state is ProfileError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message), backgroundColor: Colors.red),
          );
        }
      },
      builder: (context, state) {
        if (state is ProfileLoading || state is ProfileInitial) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state is ProfileLoaded) {
          final profile = state.profile;
          final theme = Theme.of(context);
          final name = profile['name'] as String? ?? 'User Name';
          final email = profile['email'] as String? ?? '-';
          final age = profile['age']?.toString() ?? '-';
          final gender = profile['gender'] as String? ?? '-';
          final weight = profile['weight'] != null ? '${profile['weight']} kg' : '-';
          final height = profile['height'] != null ? '${profile['height']} cm' : '-';

          final completedFields = [
            profile['name'],
            profile['email'],
            profile['age'],
            profile['gender'],
            profile['weight'],
            profile['height'],
          ].where((value) => value != null && value.toString().isNotEmpty).length;
          final progressValue = completedFields / 6;
          final progressLabel = '${(progressValue * 100).round()}% Complete';

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        theme.colorScheme.primary,
                        theme.colorScheme.primaryContainer,
                      ],
                    ),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Halo, $name', style: theme.textTheme.headlineSmall?.copyWith(color: Colors.white, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      Text('Profil dan progress nutrisi Anda', style: theme.textTheme.bodyMedium?.copyWith(color: Colors.white70)),
                      const SizedBox(height: 24),
                      Row(
                        children: [
                          _ProfileRing(
                            progress: progressValue,
                            label: progressLabel,
                            initials: name.isNotEmpty ? name[0].toUpperCase() : 'U',
                          ),
                          const SizedBox(width: 20),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Profile Completion', style: theme.textTheme.titleMedium?.copyWith(color: Colors.white70)),
                                const SizedBox(height: 12),
                                Text(progressLabel, style: theme.textTheme.headlineSmall?.copyWith(color: Colors.white, fontWeight: FontWeight.bold)),
                                const SizedBox(height: 12),
                                Text('Lengkapi data berat badan, tinggi, usia, dan jenis kelamin untuk hasil lebih akurat.', style: theme.textTheme.bodySmall?.copyWith(color: Colors.white70, height: 1.4)),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(child: _ProfileStatCard(label: 'Weight', value: weight, icon: Icons.monitor_weight)),
                    const SizedBox(width: 12),
                    Expanded(child: _ProfileStatCard(label: 'Height', value: height, icon: Icons.height)),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(child: _ProfileStatCard(label: 'Age', value: age, icon: Icons.cake)),
                    const SizedBox(width: 12),
                    Expanded(child: _ProfileStatCard(label: 'Gender', value: gender, icon: Icons.male)),
                  ],
                ),
                const SizedBox(height: 24),
                Card(
                  margin: EdgeInsets.zero,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  child: Column(
                    children: [
                      ListTile(
                        leading: const Icon(Icons.email),
                        title: const Text('Email'),
                        subtitle: Text(email),
                      ),
                      const Divider(height: 0),
                      ListTile(
                        leading: const Icon(Icons.person),
                        title: const Text('Nama Lengkap'),
                        subtitle: Text(name),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                Card(
                  margin: EdgeInsets.zero,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  child: Column(
                    children: [
                      ListTile(
                        leading: CircleAvatar(
                          backgroundColor: theme.colorScheme.primary.withOpacity(0.15),
                          child: Icon(Icons.edit, color: theme.colorScheme.primary),
                        ),
                        title: const Text('Edit Profile'),
                        subtitle: const Text('Perbarui data pribadi dan nutrisi'),
                        trailing: const Icon(Icons.arrow_forward_ios, size: 18),
                        onTap: () {
                          context.go('/edit-profile', extra: profile);
                        },
                      ),
                      const Divider(height: 0),
                      ListTile(
                        leading: CircleAvatar(
                          backgroundColor: theme.colorScheme.primary.withOpacity(0.15),
                          child: Icon(Icons.bar_chart, color: theme.colorScheme.primary),
                        ),
                        title: const Text('Lihat Dashboard'),
                        subtitle: const Text('Cek ring progress nutrisi dan aktivitas'),
                        trailing: const Icon(Icons.arrow_forward_ios, size: 18),
                        onTap: () {
                          context.go('/dashboard');
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        }

        return const Center(child: Text('Profile not available'));
      },
    );
  }
}

class _ProfileRing extends StatelessWidget {
  final double progress;
  final String label;
  final String initials;

  const _ProfileRing({
    required this.progress,
    required this.label,
    required this.initials,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SizedBox(
      width: 110,
      height: 110,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CircularProgressIndicator(
            value: progress.clamp(0.0, 1.0),
            strokeWidth: 10,
            backgroundColor: theme.colorScheme.onPrimary.withOpacity(0.2),
            color: Colors.white,
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircleAvatar(
                radius: 28,
                backgroundColor: Colors.white,
                child: Text(initials, style: theme.textTheme.headlineSmall?.copyWith(color: theme.colorScheme.primary, fontWeight: FontWeight.bold)),
              ),
              const SizedBox(height: 8),
              Text(label, textAlign: TextAlign.center, style: theme.textTheme.bodySmall?.copyWith(color: Colors.white70)),
            ],
          ),
        ],
      ),
    );
  }
}

class _ProfileStatCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;

  const _ProfileStatCard({
    required this.label,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: Theme.of(context).colorScheme.primary),
          const SizedBox(height: 12),
          Text(label, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.grey[600])),
          const SizedBox(height: 8),
          Text(value, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
