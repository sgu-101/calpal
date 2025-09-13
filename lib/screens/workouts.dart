import 'package:flutter/material.dart';
import 'workoutquiz.dart';
import '../services/workout_generator.dart';

class WorkoutsScreen extends StatefulWidget {
  @override
  _WorkoutsScreenState createState() => _WorkoutsScreenState();
}

class _WorkoutsScreenState extends State<WorkoutsScreen> {
  String? todayWorkout;

  @override
  void initState() {
    super.initState();
    loadTodayWorkout();
  }

  void loadTodayWorkout() {
    final workout = WorkoutGenerator.getTodaysWorkout();
    setState(() {
      todayWorkout = workout;
    });
  }

  void _goToQuiz() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => WorkoutQuizScreen()),
    );
    loadTodayWorkout(); // Refresh after returning
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Workouts')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            if (todayWorkout != null)
              Text(
                "Today's Workout:\n\n$todayWorkout",
                style: TextStyle(fontSize: 18),
              )
            else
              Text(
                "No workout yet. Set your preferences to get started!",
                style: TextStyle(fontSize: 16),
              ),
            Center(
                child: ElevatedButton.icon(
              onPressed: _goToQuiz,
              icon: Icon(Icons.settings),
              label: Text('Set Preferences'),
            )),
          ],
        ),
      ),
    );
  }
}
