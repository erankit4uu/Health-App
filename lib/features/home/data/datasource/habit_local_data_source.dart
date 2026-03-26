import 'package:health_habit_assistant/features/home/domain/entities/habit_log.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/habit_model.dart';

abstract class HabitLocalDataSource {
  Future<void> cacheHabit(HabitLog habit);
  List<HabitLog> getLastHabits();
}

class HabitLocalDataSourceImpl implements HabitLocalDataSource {
  final Box habitBox;
  HabitLocalDataSourceImpl(this.habitBox);

  @override
  Future<void> cacheHabit(HabitLog habit) async {
    await habitBox.put(habit.id, habit.toJson());
  }

  @override
  List<HabitLog> getLastHabits() {
    return habitBox.values
        .map((json) => HabitLog.fromJson(Map<String, dynamic>.from(json), ""))
        .toList();
  }
}