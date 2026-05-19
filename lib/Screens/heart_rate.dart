import 'package:flutter/material.dart';
import 'package:health/health.dart';

class HeartRateScreen extends StatefulWidget {
  @override
  _HeartRateScreenState createState() => _HeartRateScreenState();
}

class _HeartRateScreenState extends State<HeartRateScreen> {
  int _heartRate = 0;

  void fetchHeartRate() async {
    final HealthFactory health = HealthFactory();
    bool success =
        await health.requestAuthorization([HealthDataType.HEART_RATE]);

    if (success) {
      List<HealthDataPoint> healthData = await health.getHealthDataFromTypes(
        DateTime.now().subtract(Duration(days: 1)),
        DateTime.now(),
        [HealthDataType.HEART_RATE],
      );

      setState(() {
        if (healthData.isNotEmpty && healthData.last.value is double) {
          // Cast to double before converting to int
          _heartRate = (healthData.last.value as double).toInt();
        } else {
          _heartRate = 0;
        }
      });
    }
  }

  @override
  void initState() {
    super.initState();
    fetchHeartRate();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Heart Rate Monitor')),
      body: Center(child: Text('Heart Rate: $_heartRate bpm')),
    );
  }
}
