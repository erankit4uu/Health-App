import '../../domain/entities/habit_entity.dart';

class HabitModel extends HabitEntity {
  const HabitModel({
    required super.id,
    required super.waterMl,
    required super.sleepHours,
    required super.exerciseMins,
    required super.mood,
    required super.date,
  });

  factory HabitModel.fromJson(Map<String, dynamic> json, String id) {
    return HabitModel(
      id: id,
      waterMl: json['waterMl'] ?? 0,
      sleepHours: (json['sleepHours'] ?? 0).toDouble(),
      exerciseMins: json['exerciseMins'] ?? 0,
      mood: json['mood'] ?? 'Neutral',
      date: json['date'] != null ? DateTime.parse(json['date']) : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'waterMl': waterMl,
      'sleepHours': sleepHours,
      'exerciseMins': exerciseMins,
      'mood': mood,
      'date': date.toIso8601String(),
    };
  }
}