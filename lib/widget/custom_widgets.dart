import 'package:flutter/material.dart';

class ProgressBar extends StatelessWidget {
  final double progress;
  final Color color;
  final String label;

  ProgressBar(
      {required this.progress, required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(label, style: TextStyle(fontSize: 16)),
        SizedBox(height: 5),
        LinearProgressIndicator(
          value: progress,
          minHeight: 8.0,
          backgroundColor: Colors.grey[300],
          color: color,
        ),
        SizedBox(height: 5),
        Text('${(progress * 100).toStringAsFixed(0)}%'),
      ],
    );
  }
}
