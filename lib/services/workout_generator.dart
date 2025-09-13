import 'package:intl/intl.dart';

class WorkoutGenerator {
  static String? _goal;
  static String? _level;
  static bool _hasEquipment = false;

  static void savePreferences({
    required String goal,
    required String level,
    required bool hasEquipment,
  }) {
    _goal = goal;
    _level = level;
    _hasEquipment = hasEquipment;
  }

  static String? getTodaysWorkout() {
    if (_goal == null || _level == null) return null;

    final today = DateFormat('EEEE').format(DateTime.now());

    // Basic example logic — customize as needed
    if (_goal == 'Muscle Gain') {
      return _hasEquipment
          ? "$today Plan:\n- Barbell Squats\n- Bench Press\n- Rows"
          : "$today Plan:\n- Push-Ups\n- Air Squats\n- Dips";
    } else if (_goal == 'Weight Loss') {
      return "$today Plan:\n- Jump Rope\n- Burpees\n- Mountain Climbers";
    } else {
      return "$today Plan:\n- Jogging\n- Planks\n- Jumping Jacks";
    }
  }
}
