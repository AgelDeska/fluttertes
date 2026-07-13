import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import '../../../core/theme/app_colors.dart';
import '../../bloc/classify/classify_bloc.dart';
import '../../bloc/classify/classify_event.dart';
import '../../bloc/classify/classify_state.dart';

class CameraPage extends StatefulWidget {
  const CameraPage({super.key});

  @override
  State<CameraPage> createState() => _CameraPageState();
}

class _CameraPageState extends State<CameraPage> {
  final ImagePicker _imagePicker = ImagePicker();

  Future<void> _captureFromCamera() async {
    final XFile? photo = await _imagePicker.pickImage(
      source: ImageSource.camera,
      preferredCameraDevice: CameraDevice.rear,
    );

    if (photo != null && mounted) {
      context.read<ClassifyBloc>().add(ClassifyImageEvent(photo.path)); //[cite: 7]
    }
  }

  Future<void> _pickFromGallery() async {
    final XFile? image = await _imagePicker.pickImage(
      source: ImageSource.gallery,
    );

    if (image != null && mounted) {
      context.read<ClassifyBloc>().add(ClassifyImageEvent(image.path)); //[cite: 7]
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Pindai Makanan', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)), //[cite: 7]
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: isDark ? Colors.white : AppColors.textPrimary, //[cite: 7]
      ),
      body: BlocListener<ClassifyBloc, ClassifyState>(
        listener: (context, state) {
          if (state is ClassifySuccess) {
            context.go(
              '/classify-result',
              extra: {
                'className': state.className,
                'confidence': state.confidence,
                'predictions': state.topPredictions,
              },
            ); //[cite: 7]
            context.read<ClassifyBloc>().add(const ResetClassificationEvent()); //[cite: 7]
          } else if (state is ClassifyError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message), //[cite: 7]
                backgroundColor: AppColors.dangerRose, //[cite: 7]
                behavior: SnackBarBehavior.floating, //[cite: 7]
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
            );
          }
        },
        child: BlocBuilder<ClassifyBloc, ClassifyState>(
          builder: (context, state) {
            if (state is ClassifyLoading) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(32.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Loading Animasi Progress Linear yang Premium
                      Container(
                        width: 80,
                        height: 80,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppColors.primary.withAlpha(20),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const CircularProgressIndicator(
                          strokeWidth: 3,
                          valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary), //[cite: 7]
                        ),
                      ),
                      const SizedBox(height: 24),
                      Text(
                        'AI sedang menganalisis makanan...', //[cite: 7]
                        style: TextStyle(
                          fontSize: 16, 
                          fontWeight: FontWeight.bold,
                          color: isDark ? Colors.grey[200] : AppColors.textPrimary //[cite: 7]
                        ),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'Menghitung rincian kalori dan makronutrisi',
                        style: TextStyle(fontSize: 13, color: Colors.grey),
                      ),
                    ],
                  ),
                ),
              );
            }

            return SingleChildScrollView(
              physics: const BouncingScrollPhysics(), //[cite: 7]
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // 1. Kartu Ilustrasi Utama
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: isDark ? Colors.grey[900] : Colors.grey[50],
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: isDark ? Colors.grey[800]! : Colors.grey[200]!),
                    ),
                    child: Column(
                      children: [
                        Container(
                          width: 80,
                          height: 80,
                          decoration: BoxDecoration(
                            color: AppColors.primary.withAlpha(20), //[cite: 7]
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.center_focus_strong_rounded,
                            size: 36,
                            color: AppColors.primary,
                          ),
                        ),
                        const SizedBox(height: 20),
                        const Text(
                          'Kenali Nutrisi via Kamera',
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, letterSpacing: -0.3),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Ambil foto atau pilih gambar makanan untuk mendeteksi kalori secara instan berbasis kecerdasan buatan.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 13, 
                            color: isDark ? Colors.grey[400] : AppColors.textSecondary, //[cite: 7]
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Label Aksi
                  Text(
                    'PILIH METODE PEMINDAIAN',
                    style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.grey[500], letterSpacing: 0.8),
                  ),
                  const SizedBox(height: 12),

                  // 2. Tombol Aksi Berdampingan (Split Card Actions)
                  Row(
                    children: [
                      Expanded(
                        child: _buildActionCard(
                          icon: Icons.camera_alt_rounded,
                          title: 'Kamera Live',
                          subtitle: 'Potret langsung',
                          onTap: _captureFromCamera, //[cite: 7]
                          isDark: isDark,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: _buildActionCard(
                          icon: Icons.photo_library_rounded,
                          title: 'Galeri Foto',
                          subtitle: 'Pilih dari album',
                          onTap: _pickFromGallery, //[cite: 7]
                          isDark: isDark,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),

                  // 3. Bagian Tips Pemindaian yang Edukatif (Smart Tips)
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: isDark ? Colors.transparent : AppColors.primary.withAlpha(8),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.primary.withAlpha(20)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.lightbulb_outline_rounded, size: 18, color: AppColors.primary),
                            const SizedBox(width: 8),
                            Text(
                              'Tips Pemindaian Akurat',
                              style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: isDark ? Colors.white : AppColors.textPrimary),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
_buildTipsRow(Icons.wb_sunny_outlined, 'Pastikan pencahayaan sekitar makanan cukup terang.'),
                        _buildTipsRow(Icons.center_focus_strong_rounded, 'Posisikan satu jenis makanan utama tepat di tengah frame.'), // Ganti ke ikon ini
                        _buildTipsRow(Icons.layers_clear_rounded, 'Hindari objek lain yang menghalangi porsi makanan.'),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  // Widget Pembantu untuk Membuat Kartu Opsi Pilihan Gambar Premium
  Widget _buildActionCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
    required bool isDark,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
        decoration: BoxDecoration(
          color: isDark ? Colors.grey[900] : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: isDark ? Colors.grey[800]! : Colors.grey[200]!),
          boxShadow: [
            if (!isDark)
              BoxShadow(
                color: Colors.grey.withAlpha(10),
                blurRadius: 10,
                offset: const Offset(0, 4),
              )
          ],
        ),
        child: Column(
          children: [
            CircleAvatar(
              radius: 24,
              backgroundColor: AppColors.primary.withAlpha(15),
              child: Icon(icon, color: AppColors.primary, size: 24),
            ),
            const SizedBox(height: 14),
            Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: const TextStyle(color: Colors.grey, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }

  // Widget Pembantu Baris Informasi Tips
  Widget _buildTipsRow(IconData icon, String hintText) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 14, color: Colors.grey),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              hintText,
              style: const TextStyle(fontSize: 12, color: Colors.grey, height: 1.3),
            ),
          ),
        ],
      ),
    );
  }
}