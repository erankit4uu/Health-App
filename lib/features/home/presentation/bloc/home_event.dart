import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:health_habit_assistant/features/home/data/repositories/habit_repository_impl.dart';
import '../../domain/entities/habit_log.dart';

// Events
abstract class HomeEvent extends Equatable {
  @override
  List<Object?> get props => [];
}
class LoadHabits extends HomeEvent {}
class AddWaterEvent extends HomeEvent { final int amount; AddWaterEvent(this.amount); }
class UpdateMoodEvent extends HomeEvent { final String mood; UpdateMoodEvent(this.mood); }

// States
abstract class HomeState extends Equatable {
  @override
  List<Object?> get props => [];
}
class HomeLoading extends HomeState {}
class HomeLoaded extends HomeState {
  final HabitLog dailyLog;
  final String aiInsight;
  HomeLoaded(this.dailyLog, this.aiInsight);
  @override
  List<Object?> get props => [dailyLog, aiInsight];
}

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final HabitRepositoryImpl repository;

  HomeBloc(this.repository) : super(HomeLoading()) {
    on<LoadHabits>((event, emit) async {
      // Listen to the stream from our repository (which handles offline/online)
      await emit.forEach(
        repository.getHabits(),
        onData: (List<HabitLog> logs) {
          final today = logs.isNotEmpty ? logs.first : HabitLog.empty();
          return HomeLoaded(today, _generateInsight(today));
        },
      );
    });

    on<AddWaterEvent>((event, emit) async {
      if (state is HomeLoaded) {
        final current = (state as HomeLoaded).dailyLog;

        await repository.updateHabit(current.copyWith(waterMl: current.waterMl + event.amount));
      }
    });
  }

  String _generateInsight(HabitLog log) {
    if (log.waterMl < 1000) return "You're a bit behind on hydration. Drink two glasses now!";
    if (log.sleepHours < 6) return "Short sleep detected. Try a 20-min power nap today.";
    return "Great job! You are hitting your wellness targets.";
  }
}