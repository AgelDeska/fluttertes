import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../bloc/auth/auth_cubit.dart';
import '../../bloc/auth/auth_state.dart';
import '../../bloc/profile/profile_cubit.dart';
import '../../bloc/profile/profile_state.dart';

class EditProfilePage extends StatefulWidget {
  final Map<String, dynamic>? initialProfile;

  const EditProfilePage({super.key, this.initialProfile});

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  late final TextEditingController _nameController;
  late final TextEditingController _emailController;
  late final TextEditingController _ageController;
  late final TextEditingController _weightController;
  late final TextEditingController _heightController;
  String? _selectedGender;

  @override
  void initState() {
    super.initState();
    final profile = widget.initialProfile ?? {};
    _nameController = TextEditingController(text: profile['name'] as String? ?? '');
    _emailController = TextEditingController(text: profile['email'] as String? ?? '');
    _ageController = TextEditingController(text: profile['age']?.toString() ?? '');
    _weightController = TextEditingController(text: profile['weight']?.toString() ?? '');
    _heightController = TextEditingController(text: profile['height']?.toString() ?? '');
    
    // Inisialisasi nilai gender
    final genderRaw = profile['gender'] as String? ?? '';
    if (genderRaw == 'Pria' || genderRaw == 'L' || genderRaw == 'Male') {
      _selectedGender = 'Pria';
    } else if (genderRaw == 'Wanita' || genderRaw == 'P' || genderRaw == 'Female') {
      _selectedGender = 'Wanita';
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _ageController.dispose();
    _weightController.dispose();
    _heightController.dispose();
    super.dispose();
  }

  void _saveProfile(BuildContext context) {
    final name = _nameController.text.trim();
    final age = int.tryParse(_ageController.text.trim()) ?? 0;
    final weight = double.tryParse(_weightController.text.trim()) ?? 0.0;
    final height = double.tryParse(_heightController.text.trim()) ?? 0.0;

    if (name.isEmpty || age <= 0 || _selectedGender == null || weight <= 0 || height <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Silakan isi seluruh formulir data profil dengan benar'),
          backgroundColor: AppColors.dangerRose,
        ),
      );
      return;
    }

    context.read<ProfileCubit>().updateProfile({
      'name': name,
      'age': age,
      'gender': _selectedGender,
      'weight': weight,
      'height': height,
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return MultiBlocListener(
      listeners: [
        BlocListener<ProfileCubit, ProfileState>(
          listener: (context, state) {
            if (state is ProfileError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.message), backgroundColor: AppColors.dangerRose),
              );
            } else if (state is ProfileLoaded) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Profil Anda berhasil diperbarui!'), backgroundColor: AppColors.successGreen),
              );
              context.pop();
            }
          },
        ),
        BlocListener<AuthCubit, AuthState>(
          listener: (context, state) {
            if (state is AuthUnauthenticated) {
              context.go('/login');
            }
          },
        ),
      ],
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Edit Profil', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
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
                // Sesi Judul Atas
                Text(
                  'Data Pribadi & Fisik',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: isDark ? Colors.white : AppColors.textPrimary),
                ),
                const SizedBox(height: 4),
                Text(
                  'Perbarui parameter tubuh Anda untuk perhitungan kalkulasi gizi yang akurat.',
                  style: TextStyle(fontSize: 13, color: isDark ? Colors.grey[400] : AppColors.textSecondary),
                ),
                const SizedBox(height: 24),

                // Grup Input Form
                _buildTextField(
                  label: 'Nama Lengkap',
                  controller: _nameController,
                  icon: Icons.person_rounded,
                ),
                const SizedBox(height: 16),
                _buildTextField(
                  label: 'Alamat Email (Tidak dapat diubah)',
                  controller: _emailController,
                  enabled: false,
                  icon: Icons.email_rounded,
                ),
                const SizedBox(height: 16),
                _buildTextField(
                  label: 'Usia (Tahun)',
                  controller: _ageController,
                  keyboardType: TextInputType.number,
                  icon: Icons.cake_rounded,
                ),
                const SizedBox(height: 16),

                // KOMPONEN PERBAIKAN: Menggunakan DropdownButtonFormField dengan initialValue terbaru agar bebas error
                DropdownButtonFormField<String>(
                  initialValue: _selectedGender,
                  decoration: InputDecoration(
                    labelText: 'Jenis Kelamin',
                    prefixIcon: const Icon(Icons.wc_rounded),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
                    contentPadding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  items: const [
                    DropdownMenuItem(value: 'Pria', child: Text('Pria')),
                    DropdownMenuItem(value: 'Wanita', child: Text('Wanita')),
                  ],
                  onChanged: (value) {
                    setState(() {
                      _selectedGender = value;
                    });
                  },
                ),
                const SizedBox(height: 16),
                _buildTextField(
                  label: 'Berat Badan (kg)',
                  controller: _weightController,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  icon: Icons.monitor_weight_rounded,
                ),
                const SizedBox(height: 16),
                _buildTextField(
                  label: 'Tinggi Badan (cm)',
                  controller: _heightController,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  icon: Icons.height_rounded,
                ),
                const SizedBox(height: 32),

                // Tombol Simpan Perubahan Profil
                BlocBuilder<ProfileCubit, ProfileState>(
                  builder: (context, state) {
                    final isLoading = state is ProfileLoading;
                    return ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                        elevation: 0,
                      ),
                      onPressed: isLoading ? null : () => _saveProfile(context),
                      child: isLoading
                          ? const SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(strokeWidth: 2, valueColor: AlwaysStoppedAnimation<Color>(Colors.white)),
                            )
                          : const Text('Simpan Perubahan', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    );
                  },
                ),
                const SizedBox(height: 12),

                // Tombol Keluar Akun (Logout)
                OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: AppColors.dangerRose, width: 1.2),
                    foregroundColor: AppColors.dangerRose,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                  onPressed: () {
                    context.read<AuthCubit>().logout();
                  },
                  icon: const Icon(Icons.logout_rounded, size: 18),
                  label: const Text('Keluar dari Akun', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Widget Helper Pembuat Kolom Input Teks yang Rapi
  Widget _buildTextField({
    required String label,
    required TextEditingController controller,
    required IconData icon,
    bool enabled = true,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextField(
      controller: controller,
      enabled: enabled,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
        contentPadding: const EdgeInsets.symmetric(vertical: 16),
      ),
    );
  }
}