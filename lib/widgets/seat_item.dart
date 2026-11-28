import 'package:flutter/material.dart';

class SeatItem extends StatelessWidget {
  final String seatId;
  final bool isBooked;
  final bool isSelected;
  final VoidCallback onTap;

  const SeatItem({
    super.key,
    required this.seatId,
    required this.isBooked,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    Color backgroundColor;
    Color borderColor;
    Color textColor;

    if (isBooked) {
      backgroundColor = const Color(0xFF2A2D37);
      borderColor = Colors.transparent;
      textColor = Colors.white24;
    } else if (isSelected) {
      backgroundColor = const Color(0xFFFFB300);
      borderColor = const Color(0xFFFFC107);
      textColor = Colors.black;
    } else {
      backgroundColor = const Color(0xFF1B1E28);
      borderColor = Colors.white24;
      textColor = Colors.white70;
    }

    return GestureDetector(
      onTap: isBooked ? null : onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        width: 30,
        height: 32,
        margin: const EdgeInsets.symmetric(horizontal: 2.5, vertical: 4),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(8),
            topRight: Radius.circular(8),
            bottomLeft: Radius.circular(3),
            bottomRight: Radius.circular(3),
          ),
          border: Border.all(color: borderColor, width: 1.2),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: const Color(0xFFFFB300).withValues(alpha: 0.4),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ]
              : null,
        ),
        child: Center(
          child: Text(
            seatId,
            style: TextStyle(
              color: textColor,
              fontSize: 10,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}
