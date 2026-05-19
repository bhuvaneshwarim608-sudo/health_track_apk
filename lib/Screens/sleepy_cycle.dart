import 'package:flutter/material.dart';

import '../models.dart';

class SleepCycleScreen extends StatefulWidget {
  @override
  _SleepCycleScreenState createState() => _SleepCycleScreenState();
}

class _SleepCycleScreenState extends State<SleepCycleScreen> {
  SleepCycle sleepCycle = SleepCycle(sleepHours: 0, goal: 8); // 8-hour goal

  void logSleep(int hours) {
    setState(() {
      sleepCycle.sleepHours += hours;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Sleep Cycle Tracker')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Sleep Goal: ${sleepCycle.goal} hrs',
                style: TextStyle(fontSize: 18)),
            SizedBox(height: 20),
            LinearProgressIndicator(value: sleepCycle.progress),
            SizedBox(height: 20),
            Text('${sleepCycle.sleepHours} hrs / ${sleepCycle.goal} hrs'),
            SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                    onPressed: () => logSleep(1), child: Text('+1 hr')),
                SizedBox(width: 10),
                ElevatedButton(
                    onPressed: () => logSleep(2), child: Text('+2 hrs')),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
