import 'package:flutter/material.dart';

import '../models.dart';

class WaterIntakeScreen extends StatefulWidget {
  @override
  _WaterIntakeScreenState createState() => _WaterIntakeScreenState();
}

class _WaterIntakeScreenState extends State<WaterIntakeScreen> {
  WaterIntake waterIntake =
      WaterIntake(intake: 0, goal: 2000); // Default goal is 2000ml

  void addWater(int amount) {
    setState(() {
      waterIntake.intake += amount;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Water Intake Tracker')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Daily Goal: ${waterIntake.goal} ml',
                style: TextStyle(fontSize: 18)),
            SizedBox(height: 20),
            LinearProgressIndicator(value: waterIntake.progress),
            SizedBox(height: 20),
            Text('${waterIntake.intake} ml / ${waterIntake.goal} ml'),
            SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                    onPressed: () => addWater(250), child: Text('+250 ml')),
                SizedBox(width: 10),
                ElevatedButton(
                    onPressed: () => addWater(500), child: Text('+500 ml')),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
