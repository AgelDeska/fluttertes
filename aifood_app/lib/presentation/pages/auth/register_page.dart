import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../bloc/auth/auth_cubit.dart';
import '../../bloc/auth/auth_state.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _ageController = TextEditingController();
  final _weightController = TextEditingController();
  final _heightController = TextEditingController();
  
  String _gender = 'L';
  String _activityLevel = 'sedentary';
  bool _obscurePassword = true;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _ageController.dispose();
    _weightController.dispose();
    _heightController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Buat Akun Baru', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: isDark ? Colors.white : AppColors.textPrimary,
      ),
      body: BlocListener<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state is AuthSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Pendaftaran berhasil! Akun Anda telah siap.'),
                backgroundColor: AppColors.successGreen,
                behavior: SnackBarBehavior.floating,
              ),
            );
            context.go('/');
          } else if (state is AuthFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: AppColors.dangerRose,
                behavior: SnackBarBehavior.floating,
              ),
            );
          }
        },
        child: BlocBuilder<AuthCubit, AuthState>(
          builder: (context, state) {
            final isLoading = state is AuthLoading;

            return SafeArea(
              child: Form(
                key: _formKey,
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Judul & Subjudul Onboarding
                      Text(
                        'Lengkapi Profil Anda',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w900,
                          color: AppColors.primary,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Data fisik Anda digunakan oleh AI untuk menghitung target kebutuhan kalori harian secara akurat.',
                        style: TextStyle(
                          fontSize: 13,
                          color: isDark ? Colors.grey[400] : AppColors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 28),

                      // ================= SECTION 1: AKUN =================
                      _buildSectionTitle('Informasi Kredensial Akun'),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _nameController,
                        enabled: !isLoading,
                        decoration: InputDecoration(
                          labelText: 'Nama Lengkap',
                          prefixIcon: const Icon(Icons.person_outline_rounded),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
                        ),
                        validator: (value) => value == null || value.trim().isEmpty ? 'Nama tidak boleh kosong' : null,
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _emailController,
                        enabled: !isLoading,
                        keyboardType: TextInputType.emailAddress,
                        decoration: InputDecoration(
                          labelText: 'Alamat Email',
                          hintText: 'nama@gmail.com',
                          prefixIcon: const Icon(Icons.email_outlined),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
                        ),
                        validator: (value) => value == null || !value.contains('@') ? 'Masukkan email yang valid' : null,
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _passwordController,
                        enabled: !isLoading,
                        obscureText: _obscurePassword,
                        decoration: InputDecoration(
                          labelText: 'Password',
                          prefixIcon: const Icon(Icons.lock_outline_rounded),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
                          suffixIcon: IconButton(
                            onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
                            icon: Icon(_obscurePassword ? Icons.visibility_off_rounded : Icons.visibility_rounded),
                          ),
                        ),
                        validator: (value) => value == null || value.length < 8 ? 'Password minimal harus 8 karakter' : null,
                      ),
                      const SizedBox(height: 28),

                      // ================= SECTION 2: METRIK FISIK =================
                      _buildSectionTitle('Komposisi Tubuh & Aktivitas'),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              controller: _ageController,
                              enabled: !isLoading,
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                labelText: 'Usia',
                                suffixText: 'thn',
                                border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
                              ),
                              validator: (value) => value == null || value.isEmpty ? 'Isi usia' : null,
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: DropdownButtonFormField<String>(
                              initialValue: _gender,
                              decoration: InputDecoration(
                                enabled: !isLoading,
                                labelText: 'Gender',
                                border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
                              ),
                              items: const [
                                DropdownMenuItem<String>(value: 'L', child: Text('Pria')),
                                DropdownMenuItem<String>(value: 'P', child: Text('Wanita')),
                              ],
                              onChanged: isLoading ? null : (value) {
                                if (value != null) setState(() => _gender = value);
                              },
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              controller: _weightController,
                              enabled: !isLoading,
                              keyboardType: const TextInputType.numberWithOptions(decimal: true),
                              decoration: InputDecoration(
                                labelText: 'Berat Badan',
                                suffixText: 'kg',
                                border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
                              ),
                              validator: (value) => value == null || value.isEmpty ? 'Isi berat' : null,
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: TextFormField(
                              controller: _heightController,
                              enabled: !isLoading,
                              keyboardType: const TextInputType.numberWithOptions(decimal: true),
                              decoration: InputDecoration(
                                labelText: 'Tinggi Badan',
                                suffixText: 'cm',
                                border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
                              ),
                              validator: (value) => value == null || value.isEmpty ? 'Isi tinggi' : null,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      
                      // ================= BAGIAN YANG DIPERBAIKI =================
                      DropdownButtonFormField<String>(
                        isExpanded: true, // Membuat dropdown melebar mengikuti batas layout aman
                        initialValue: _activityLevel,
                        decoration: InputDecoration(
                          enabled: !isLoading,
                          labelText: 'Tingkat Aktivitas Harian',
                          prefixIcon: const Icon(Icons.directions_run_rounded),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
                        ),
                        items: const [
                          DropdownMenuItem<String>(
                            value: 'sedentary', 
                            child: Text('Sangat Jarang Berolahraga (Sedentary)', overflow: TextOverflow.ellipsis),
                          ),
                          DropdownMenuItem<String>(
                            value: 'light', 
                            child: Text('Olahraga Ringan 1-3x/minggu (Light)', overflow: TextOverflow.ellipsis),
                          ),
                          DropdownMenuItem<String>(
                            value: 'moderate', 
                            child: Text('Olahraga Sedang 3-5x/minggu (Moderate)', overflow: TextOverflow.ellipsis),
                          ),
                          DropdownMenuItem<String>(
                            value: 'active', 
                            child: Text('Olahraga Berat 6-7x/minggu (Active)', overflow: TextOverflow.ellipsis),
                          ),
                        ],
                        onChanged: isLoading ? null : (value) {
                          if (value != null) setState(() => _activityLevel = value);
                        },
                      ),
                      // =========================================================
                      
                      const SizedBox(height: 36),

                      // Tombol Eksekusi Registrasi Akun
                      SizedBox(
                        height: 52,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                            elevation: 0,
                          ),
                          onPressed: isLoading
                              ? null
                              : () {
                                  if (_formKey.currentState?.validate() == true) {
                                    try {
                                      context.read<AuthCubit>().register(
                                            _nameController.text.trim(),
                                            _emailController.text.trim(),
                                            _passwordController.text,
                                            int.parse(_ageController.text),
                                            _gender,
                                            double.parse(_weightController.text),
                                            double.parse(_heightController.text),
                                            _activityLevel,
                                          );
                                    } catch (e) {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        const SnackBar(
                                          content: Text('Pastikan kolom Usia, Berat, dan Tinggi diisi angka yang valid.'),
                                          backgroundColor: AppColors.dangerRose,
                                          behavior: SnackBarBehavior.floating,
                                        ),
                                      );
                                    }
                                  }
                                },
                          child: isLoading
                              ? const SizedBox(
                                  height: 24,
                                  width: 24,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2.5,
                                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                                  ),
                                )
                              : const Text(
                                  'Daftarkan Akun',
                                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                                ),
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Navigasi Kembali ke Login
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Sudah memiliki akun?",
                            style: TextStyle(color: isDark ? Colors.grey[400] : AppColors.textSecondary),
                          ),
                          TextButton(
                            onPressed: isLoading ? null : () => context.go('/login'),
                            child: const Text(
                              'Masuk Disini',
                              style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.primary),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.bold,
        color: Colors.grey,
        letterSpacing: 0.5,
      ),
    );
  }
}