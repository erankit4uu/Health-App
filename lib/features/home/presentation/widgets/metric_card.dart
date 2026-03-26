import 'package:flutter/material.dart';

class MetricCard extends StatelessWidget {
  final String title, value, goal;
  final IconData icon;
  final Color color;
  final double progress;

  const MetricCard({super.key, required this.title, required this.value, required this.goal, required this.icon, required this.color, required this.progress});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      color: color.withOpacity(0.3),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(backgroundColor: color, child: Icon(icon, color: Colors.black87)),
            const Spacer(),
            Text(value, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
            const SizedBox(height: 8),
            LinearProgressIndicator(
              value: progress.clamp(0.0, 1.0),
              backgroundColor: Colors.white24,
              color: Colors.black87,
              borderRadius: BorderRadius.circular(10),
            ),
            const SizedBox(height: 4),
            Text(goal, style: Theme.of(context).textTheme.bodySmall),
          ],
        ),
      ),
    );
  }
}