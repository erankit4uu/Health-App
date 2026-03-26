import 'package:equatable/equatable.dart';

import '../../data/models/habit_model.dart';

class HabitLog extends Equatable {
  final String id;
  final int waterMl;
  final double sleepHours;
  final int exerciseMins;
  final String mood;
  final DateTime date;
  final bool isSynced;

  const HabitLog({
    required this.id,
    required this.waterMl,
    required this.sleepHours,
    required this.exerciseMins,
    required this.mood,
    required this.date, required this.isSynced,
  });

  factory HabitLog.fromEntity(HabitLog entity,{bool isSynced = true}) {
    return HabitLog(
      id: entity.id,
      waterMl: entity.waterMl,
      sleepHours: entity.sleepHours,
      exerciseMins: entity.exerciseMins,
      mood: entity.mood,
      date: entity.date, isSynced: isSynced,
    );
  }

  // Factory for initial state
  factory HabitLog.empty() => HabitLog(
    id: '',
    waterMl: 0,
    sleepHours: 0.0,
    exerciseMins: 0,
    mood: 'Neutral',
    date: DateTime.now(), isSynced: true,
  );

  HabitLog copyWith({
    String? id,
    int? waterMl,
    double? sleepHours,
    int? exerciseMins,
    String? mood,
    DateTime? date,
  }) {
    return HabitLog(
      id: id ?? this.id,
      waterMl: waterMl ?? this.waterMl,
      sleepHours: sleepHours ?? this.sleepHours,
      exerciseMins: exerciseMins ?? this.exerciseMins,
      mood: mood ?? this.mood,
      date: date ?? this.date, isSynced: isSynced,
    );
  }

  factory HabitLog.fromJson(Map<String, dynamic> json, String id, {bool isSynced = true}) {
    return HabitLog(
      id: id,
      waterMl: json['waterMl'] ?? 0,
      sleepHours: (json['sleepHours'] ?? 0).toDouble(),
      exerciseMins: json['exerciseMins'] ?? 0,
      mood: json['mood'] ?? 'Neutral',
      date: json['date'] != null ? DateTime.parse(json['date']) : DateTime.now(), isSynced: isSynced,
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

  @override
  List<Object?> get props => [id, waterMl, sleepHours, exerciseMins, mood, date, isSynced];
}