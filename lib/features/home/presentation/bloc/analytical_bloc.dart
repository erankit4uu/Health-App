import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:health_habit_assistant/features/home/data/repositories/habit_repository_impl.dart';
import '../../domain/entities/habit_log.dart';

abstract class AnalyticsEvent extends Equatable {
  @override
  List<Object?> get props => [];
}
class LoadWeeklyData extends AnalyticsEvent {}

abstract class AnalyticsState extends Equatable {
  @override
  List<Object?> get props => [];
}
class AnalyticsLoading extends AnalyticsState {}
class AnalyticsLoaded extends AnalyticsState {
  final List<HabitLog> weeklyLogs;
  AnalyticsLoaded(this.weeklyLogs);
}

class AnalyticsBloc extends Bloc<AnalyticsEvent, AnalyticsState> {
  final HabitRepositoryImpl repository;

  AnalyticsBloc(this.repository) : super(AnalyticsLoading()) {
    on<LoadWeeklyData>((event, emit) async {
      // Fetching only the last 7 days
      await emit.forEach(
        repository.getHabits(),
        onData: (List<HabitLog> logs) {
          final last7Days = logs.take(7).toList().reversed.toList();
          return AnalyticsLoaded(last7Days);
        },
      );
    });
  }
}