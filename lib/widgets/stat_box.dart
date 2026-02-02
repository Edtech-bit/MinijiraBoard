import 'package:flutter/material.dart';

class StatBox extends StatelessWidget {
  final String label;
  final int count;
  final Color? color;

  const StatBox({
    super.key,
    required this.label,
    required this.count,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          border: Border.all(color: color ?? Colors.grey),
          borderRadius: BorderRadius.circular(4.0),
          color: color?.withValues(alpha: 0.1),
        ),
        child: Column(
          children: [
            Text(
              label,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '$count',
              style: TextStyle(
                fontSize: 24,
                color: color,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}