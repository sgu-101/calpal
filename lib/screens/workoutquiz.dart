import 'package:flutter/material.dart';
import '../services/workout_generator.dart';

class WorkoutQuizScreen extends StatefulWidget {
  @override
  _WorkoutQuizScreenState createState() => _WorkoutQuizScreenState();
}

class _WorkoutQuizScreenState extends State<WorkoutQuizScreen> {
  String goal = 'Muscle Gain';
  String level = 'Beginner';
  bool hasEquipment = false;

  void _submit() {
    WorkoutGenerator.savePreferences(
      goal: goal,
      level: level,
      hasEquipment: hasEquipment,
    );
    Navigator.pop(context); // Return to workout screen
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Workout Preferences')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            DropdownButtonFormField<String>(
              value: goal,
              items: ['Muscle Gain', 'Weight Loss', 'Endurance']
                  .map((g) => DropdownMenuItem(value: g, child: Text(g)))
                  .toList(),
              onChanged: (val) => setState(() => goal = val!),
              decoration: InputDecoration(labelText: 'Fitness Goal'),
            ),
            DropdownButtonFormField<String>(
              value: level,
              items: ['Beginner', 'Intermediate', 'Advanced']
                  .map((l) => DropdownMenuItem(value: l, child: Text(l)))
                  .toList(),
              onChanged: (val) => setState(() => level = val!),
              decoration: InputDecoration(labelText: 'Fitness Level'),
            ),
            SwitchListTile(
              title: Text("Do you have equipment?"),
              value: hasEquipment,
              onChanged: (val) => setState(() => hasEquipment = val),
            ),
            Spacer(),
            ElevatedButton(
              onPressed: _submit,
              child: Text('Generate Workout'),
            )
          ],
        ),
      ),
    );
  }
}
