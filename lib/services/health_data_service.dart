import 'package:health/health.dart';

class HealthDataService {
  final HealthFactory _health = HealthFactory();

  /// Request permissions to access health data
  Future<bool> requestPermissions() async {
    return await _health.requestAuthorization([
      HealthDataType.STEPS,
      HealthDataType.HEART_RATE,
      HealthDataType.SLEEP_IN_BED,
      HealthDataType.ACTIVE_ENERGY_BURNED,
    ]);
  }

  /// Fetch step count data for the day
  Future<int> getStepCount() async {
    DateTime now = DateTime.now();
    DateTime midnight = DateTime(now.year, now.month, now.day);

    List<HealthDataPoint> steps = await _health.getHealthDataFromTypes(
      midnight,
      now,
      [HealthDataType.STEPS],
    );

    // Accumulate steps by casting values to double and then converting to int
    int totalSteps = steps.fold(0, (sum, dataPoint) {
      if (dataPoint.value is double) {
        return sum + (dataPoint.value as double).toInt();
      }
      return sum;
    });

    return totalSteps;
  }

  /// Fetch heart rate data
  Future<int> getHeartRate() async {
    DateTime now = DateTime.now();
    DateTime startTime =
        now.subtract(Duration(hours: 1)); // Get last hour's data

    List<HealthDataPoint> heartRateData = await _health.getHealthDataFromTypes(
      startTime,
      now,
      [HealthDataType.HEART_RATE],
    );

    // Get the latest heart rate, cast to double, and convert to int if available
    if (heartRateData.isNotEmpty && heartRateData.last.value is double) {
      return (heartRateData.last.value as double).toInt();
    }
    return 0;
  }

  /// Fetch sleep data (e.g., hours slept in the last night)
  Future<int> getSleepHours() async {
    DateTime now = DateTime.now();
    DateTime yesterday = now.subtract(Duration(days: 1));

    List<HealthDataPoint> sleepData = await _health.getHealthDataFromTypes(
      yesterday,
      now,
      [HealthDataType.SLEEP_IN_BED],
    );

    // Accumulate sleep hours by casting to double and converting to int
    int sleepHours = sleepData.fold(0, (sum, dataPoint) {
      if (dataPoint.value is double) {
        return sum + (dataPoint.value as double).toInt();
      }
      return sum;
    });

    return sleepHours;
  }
}
