import 'package:flutter/material.dart';

class SeatLegend extends StatelessWidget {
  const SeatLegend({super.key});

  Widget _buildLegendItem({
    required Color color,
    required String label,
    Border? border,
  }) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 16,
          height: 16,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(4),
            border: border,
          ),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 12,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildLegendItem(
          color: const Color(0xFF1B1E28),
          border: Border.all(color: Colors.white24),
          label: 'Available',
        ),
        const SizedBox(width: 20),
        _buildLegendItem(
          color: const Color(0xFFFFB300),
          label: 'Selected',
        ),
        const SizedBox(width: 20),
        _buildLegendItem(
          color: const Color(0xFF2A2D37),
          label: 'Booked',
        ),
      ],
    );
  }
}
