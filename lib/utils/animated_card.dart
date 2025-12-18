import 'package:flutter/material.dart';

class AnimatedFitnessCard extends StatelessWidget {
  final String title;
  final int value;
  final IconData icon;
  final String unit;

  const AnimatedFitnessCard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
    this.unit = "",
  });

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: value.toDouble()),
      duration: const Duration(seconds: 1),
      builder: (_, val, __) {
        return Card(
          shape:
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(icon, color: Colors.orange),
                    const SizedBox(width: 8),
                    Text(title,
                        style: const TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold)),
                  ],
                ),
                const SizedBox(height: 12),
                Text("${val.toInt()} $unit",
                    style: const TextStyle(
                        fontSize: 24, fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
                LinearProgressIndicator(
                  value: (val / 15000).clamp(0.0, 1.0),
                  minHeight: 8,
                  color: Colors.orange,
                  backgroundColor:
                  Theme.of(context).brightness == Brightness.dark
                      ? Colors.white24
                      : Colors.grey[300],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}