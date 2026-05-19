class WaterIntake {
  int intake; // in milliliters
  int goal; // daily goal in milliliters

  WaterIntake({required this.intake, required this.goal});

  double get progress =>
      (intake / goal).clamp(0.0, 1.0); // Limit to a max of 100%
}

class SleepCycle {
  int sleepHours;
  int goal;

  SleepCycle({required this.sleepHours, required this.goal});

  double get progress => (sleepHours / goal).clamp(0.0, 1.0);
}

class FoodItem {
  String name;
  int calories;

  FoodItem({required this.name, required this.calories});
}
