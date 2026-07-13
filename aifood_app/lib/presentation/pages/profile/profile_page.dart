import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart'; // Ditambahkan untuk penanganan Logout
import '../../bloc/profile/profile_cubit.dart';
import '../../bloc/profile/profile_state.dart';
import '../../../core/theme/app_colors.dart';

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

  // Fungsi pembantu untuk menangani proses Logout secara aman
  void _handleLogout(BuildContext context) async {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Keluar Akun', style: TextStyle(fontWeight: FontWeight.bold)),
        content: const Text('Apakah Anda yakin ingin keluar dari aplikasi AiFood?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Batal', style: TextStyle(color: Colors.grey, fontWeight: FontWeight.w600)),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(dialogContext);
              final prefs = await SharedPreferences.getInstance();
              // Menghapus token sesi log masuk lokal
              await prefs.remove('auth_token'); 
              
              if (context.mounted) {
                // Mengembalikan pengguna ke halaman Log In secara mutlak
                context.go('/login');
              }
            },
            child: const Text('Keluar', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profil Saya', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: isDark ? Colors.white : AppColors.textPrimary,
      ),
      body: BlocConsumer<ProfileCubit, ProfileState>(
        listener: (context, state) {
          if (state is ProfileError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message), backgroundColor: Colors.red),
            );
          }
        },
        builder: (context, state) {
          if (state is ProfileLoading || state is ProfileInitial) {
            return const Center(child: CircularProgressIndicator(color: AppColors.primary));
          }

          if (state is ProfileLoaded) {
            final profile = state.profile;
            final name = profile['name'] as String? ?? 'Pengguna';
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

            return SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // 1. Header Identitas Utama (Avatar Besar & Ring Progress Gabung)
                  Center(
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        SizedBox(
                          width: 100,
                          height: 100,
                          child: CircularProgressIndicator(
                            value: progressValue.clamp(0.0, 1.0),
                            strokeWidth: 5,
                            backgroundColor: isDark ? Colors.grey[800] : Colors.grey[200],
                            color: AppColors.primary,
                          ),
                        ),
                        CircleAvatar(
                          radius: 43,
                          backgroundColor: isDark ? Colors.grey[900] : AppColors.primary.withAlpha(20),
                          child: Text(
                            name.isNotEmpty ? name[0].toUpperCase() : 'U',
                            style: TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.w900,
                              color: AppColors.primary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    name,
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: isDark ? Colors.white : AppColors.textPrimary),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    email,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 14, color: Colors.grey, fontWeight: FontWeight.w400),
                  ),
                  const SizedBox(height: 28),

                  // 2. Grid Indikator Parameter Tubuh Fisik (Lebih Compact & Elegan)
                  Row(
                    children: [
                      Expanded(child: _ProfileStatTile(label: 'Berat Badan', value: weight, icon: Icons.monitor_weight_outlined, isDark: isDark)),
                      const SizedBox(width: 12),
                      Expanded(child: _ProfileStatTile(label: 'Tinggi Badan', value: height, icon: Icons.height_rounded, isDark: isDark)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(child: _ProfileStatTile(label: 'Usia', value: '$age Tahun', valueOverride: age == '-' ? '-' : null, icon: Icons.cake_outlined, isDark: isDark)),
                      const SizedBox(width: 12),
                      Expanded(child: _ProfileStatTile(label: 'Gender', value: gender, icon: Icons.wc_rounded, isDark: isDark)),
                    ],
                  ),
                  const SizedBox(height: 28),

                  // Label Group Menu
                  Padding(
                    padding: const EdgeInsets.only(left: 4, bottom: 10),
                    child: Text(
                      'PENGATURAN AKUN',
                      style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.grey[500], letterSpacing: 0.8),
                    ),
                  ),

                  // 3. Daftar Opsi Menu Utama
                  Container(
                    decoration: BoxDecoration(
                      color: isDark ? Colors.grey[900] : Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: isDark ? Colors.grey[800]! : Colors.grey[200]!),
                    ),
                    child: Column(
                      children: [
                        _MenuActionRow(
                          leadingIcon: Icons.person_outline_rounded,
                          title: 'Ubah Data Profil',
                          subtitle: 'Perbarui parameter tubuh dan target kalori',
                          isDark: isDark,
                          onTap: () {
                            context.push('/profile/edit-profile', extra: profile);
                          },
                        ),
                        _MenuActionRow(
                          leadingIcon: Icons.shield_outlined,
                          title: 'Keamanan Akun',
                          subtitle: 'Kelola kata sandi dan proteksi data',
                          isDark: isDark,
                          onTap: () {
                            // Tambahkan aksi menu jika diperlukan rute keamanan masa depan
                          },
                        ),
                        _MenuActionRow(
                          leadingIcon: Icons.help_outline_rounded,
                          title: 'Pusat Bantuan',
                          subtitle: 'Panduan penggunaan aplikasi pelacak gizi',
                          isDark: isDark,
                          isLast: true,
                          onTap: () {},
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  // 4. Tombol Logout Premium di bagian bawah luar Container menu
                  Card(
                    margin: EdgeInsets.zero,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                      side: BorderSide(color: Colors.red.withAlpha(30)),
                    ),
                    color: Colors.red.withAlpha(10),
                    child: ListTile(
                      onTap: () => _handleLogout(context),
                      leading: const Icon(Icons.logout_rounded, color: Colors.red),
                      title: const Text(
                        'Keluar dari Akun',
                        style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 15),
                      ),
                      trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 14, color: Colors.red),
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            );
          }

          return const Center(child: Text('Data profil gagal dimuat'));
        },
      ),
    );
  }
}

// Widget Komponen Kotak Informasi Fisik (Stat Card) Profesional
class _ProfileStatTile extends StatelessWidget {
  final String label;
  final String value;
  final String? valueOverride;
  final IconData icon;
  final bool isDark;

  const _ProfileStatTile({
    required this.label,
    required this.value,
    this.valueOverride,
    required this.icon,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: isDark ? Colors.grey[900] : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: isDark ? Colors.grey[800]! : Colors.grey[200]!),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 18,
            backgroundColor: isDark ? Colors.grey[850] : AppColors.primary.withAlpha(15),
            child: Icon(icon, size: 18, color: AppColors.primary),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(fontSize: 12, color: Colors.grey[500], fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: 2),
                Text(
                  valueOverride ?? value,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                    color: isDark ? Colors.white : AppColors.textPrimary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Widget Baris Menu Aksi yang Elegan & Reusable
class _MenuActionRow extends StatelessWidget {
  final IconData leadingIcon;
  final String title;
  final String subtitle;
  final bool isDark;
  final bool isLast;
  final VoidCallback onTap;

  const _MenuActionRow({
    required this.leadingIcon,
    required this.title,
    required this.subtitle,
    required this.isDark,
    this.isLast = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          onTap: onTap,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          leading: Icon(leadingIcon, color: isDark ? Colors.grey[400] : AppColors.textSecondary, size: 22),
          title: Text(
            title,
            style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15, color: isDark ? Colors.white : AppColors.textPrimary),
          ),
          subtitle: Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Text(
              subtitle,
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ),
          trailing: Icon(Icons.arrow_forward_ios_rounded, size: 14, color: Colors.grey[400]),
        ),
        if (!isLast)
          Divider(
            height: 1,
            indent: 16,
            endIndent: 16,
            color: isDark ? Colors.grey[800] : Colors.grey[200],
          ),
      ],
    );
  }
}