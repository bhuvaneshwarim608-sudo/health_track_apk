import 'package:flutter/material.dart';
import 'package:health_track_apk/Screens/step_tracker.dart';

import 'heart_rate.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Health Tracker')),
      body: GridView.count(
        crossAxisCount: 2,
        children: [
          IconButton(
              icon: Icon(Icons.directions_walk),
              onPressed: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => StepTrackerScreen()))),
          IconButton(
              icon: Icon(Icons.favorite),
              onPressed: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => HeartRateScreen()))),
          // Add more options for water intake, sleep cycle, and calorie tracker
        ],
      ),
    );
  }
}
