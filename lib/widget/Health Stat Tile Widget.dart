import 'package:flutter/material.dart';

class HealthStatTile extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  HealthStatTile(
      {required this.title,
      required this.value,
      required this.icon,
      required this.color});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: color, size: 30),
      title: Text(title),
      trailing: Text(value,
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500)),
      tileColor: color.withOpacity(0.1),
    );
  }
}
