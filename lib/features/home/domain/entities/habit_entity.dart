import 'package:equatable/equatable.dart';

class HabitEntity extends Equatable {
  final String id;
  final int waterMl;
  final double sleepHours;
  final int exerciseMins;
  final String mood;
  final DateTime date;

  const HabitEntity({
    required this.id,
    required this.waterMl,
    required this.sleepHours,
    required this.exerciseMins,
    required this.mood,
    required this.date,
  });

  @override
  List<Object?> get props => [id, waterMl, sleepHours, exerciseMins, mood, date];
}