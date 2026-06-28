import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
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
  late final TextEditingController _genderController;
  late final TextEditingController _weightController;
  late final TextEditingController _heightController;

  @override
  void initState() {
    super.initState();
    final profile = widget.initialProfile ?? {};
    _nameController = TextEditingController(text: profile['name'] as String? ?? '');
    _emailController = TextEditingController(text: profile['email'] as String? ?? '');
    _ageController = TextEditingController(text: profile['age']?.toString() ?? '');
    _genderController = TextEditingController(text: profile['gender'] as String? ?? '');
    _weightController = TextEditingController(text: profile['weight']?.toString() ?? '');
    _heightController = TextEditingController(text: profile['height']?.toString() ?? '');
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _ageController.dispose();
    _genderController.dispose();
    _weightController.dispose();
    _heightController.dispose();
    super.dispose();
  }

  void _saveProfile(BuildContext context) {
    final name = _nameController.text.trim();
    final age = int.tryParse(_ageController.text.trim()) ?? 0;
    final gender = _genderController.text.trim();
    final weight = double.tryParse(_weightController.text.trim()) ?? 0.0;
    final height = double.tryParse(_heightController.text.trim()) ?? 0.0;

    if (name.isEmpty || age <= 0 || gender.isEmpty || weight <= 0 || height <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill all profile fields correctly')), 
      );
      return;
    }

    context.read<ProfileCubit>().updateProfile({
      'name': name,
      'age': age,
      'gender': gender,
      'weight': weight,
      'height': height,
    });
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<ProfileCubit, ProfileState>(
          listener: (context, state) {
            if (state is ProfileError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.message), backgroundColor: Colors.red),
              );
            } else if (state is ProfileLoaded) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Profile updated successfully'), backgroundColor: Colors.green),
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
        appBar: AppBar(title: const Text('Edit Profile')),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildTextField(label: 'Name', controller: _nameController),
                const SizedBox(height: 12),
                _buildTextField(label: 'Email', controller: _emailController, enabled: false),
                const SizedBox(height: 12),
                _buildTextField(label: 'Age', controller: _ageController, keyboardType: TextInputType.number),
                const SizedBox(height: 12),
                _buildTextField(label: 'Gender', controller: _genderController),
                const SizedBox(height: 12),
                _buildTextField(label: 'Weight (kg)', controller: _weightController, keyboardType: TextInputType.number),
                const SizedBox(height: 12),
                _buildTextField(label: 'Height (cm)', controller: _heightController, keyboardType: TextInputType.number),
                const SizedBox(height: 24),
                BlocBuilder<ProfileCubit, ProfileState>(
                  builder: (context, state) {
                    final isLoading = state is ProfileLoading;
                    return ElevatedButton(
                      onPressed: isLoading ? null : () => _saveProfile(context),
                      child: isLoading
                          ? const SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                            )
                          : const Text('Save Profile'),
                    );
                  },
                ),
                const SizedBox(height: 12),
                OutlinedButton(
                  onPressed: () {
                    context.read<AuthCubit>().logout();
                  },
                  child: const Text('Logout'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required String label,
    required TextEditingController controller,
    bool enabled = true,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextField(
      controller: controller,
      enabled: enabled,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      ),
    );
  }
}
