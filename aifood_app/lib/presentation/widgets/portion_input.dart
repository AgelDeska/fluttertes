import 'package:flutter/material.dart';

class PortionInput extends StatelessWidget {
  final double portion;
  final ValueChanged<double> onChanged;

  const PortionInput({
    super.key,
    required this.portion,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: isDark ? Colors.grey[900] : Colors.grey[100],
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Tombol Minus
          _buildActionButton(
            icon: Icons.remove_rounded,
            onPressed: portion > 0.25 ? () => onChanged(portion - 0.25) : null,
          ),
          
          // Teks Jumlah Porsi
          Container(
            constraints: const BoxConstraints(
              minWidth: 60,
              minHeight: 40,
            ),
            alignment: Alignment.center,
            child: Text(
              '${portion.toStringAsFixed(2).replaceAll('.00', '')}x',
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          
          // Tombol Plus
          _buildActionButton(
            icon: Icons.add_rounded,
            onPressed: () => onChanged(portion + 0.25),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton({required IconData icon, VoidCallback? onPressed}) {
    return Material(
      color: onPressed == null ? Colors.transparent : const Color(0xFF14B8A6),
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          width: 36,
          height: 36,
          alignment: Alignment.center,
          child: Icon(
            icon,
            size: 20,
            color: onPressed == null ? Colors.grey[400] : Colors.white,
          ),
        ),
      ),
    );
  }
}