import 'package:flutter/material.dart';

import '../models.dart';

class CalorieTrackerScreen extends StatefulWidget {
  @override
  _CalorieTrackerScreenState createState() => _CalorieTrackerScreenState();
}

class _CalorieTrackerScreenState extends State<CalorieTrackerScreen> {
  List<FoodItem> foodLog = [];
  int totalCalories = 0;

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _calorieController = TextEditingController();

  void addFoodItem(String name, int calories) {
    setState(() {
      foodLog.add(FoodItem(name: name, calories: calories));
      totalCalories += calories;
    });
  }

  void _showAddFoodDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Add Food Item'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: _nameController,
                decoration: InputDecoration(labelText: 'Food Name'),
              ),
              TextField(
                controller: _calorieController,
                decoration: InputDecoration(labelText: 'Calories'),
                keyboardType: TextInputType.number,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                String name = _nameController.text;
                int calories = int.tryParse(_calorieController.text) ?? 0;
                if (name.isNotEmpty && calories > 0) {
                  addFoodItem(name, calories);
                  _nameController.clear();
                  _calorieController.clear();
                  Navigator.of(context).pop();
                }
              },
              child: Text('Add'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text('Cancel'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Calorie Tracker')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text('Total Calories: $totalCalories kcal',
                style: TextStyle(fontSize: 18)),
            SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: foodLog.length,
                itemBuilder: (context, index) {
                  final food = foodLog[index];
                  return ListTile(
                    title: Text(food.name),
                    subtitle: Text('${food.calories} kcal'),
                  );
                },
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: _showAddFoodDialog,
              child: Text('Add Food Item'),
            ),
          ],
        ),
      ),
    );
  }
}
