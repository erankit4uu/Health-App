import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:health_habit_assistant/core/utils/routes/route_generator.dart';
import 'package:health_habit_assistant/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:health_habit_assistant/features/home/presentation/widgets/aiinsight_card.dart';
import 'package:health_habit_assistant/features/home/presentation/widgets/metric_card.dart';
import 'package:health_habit_assistant/features/home/presentation/widgets/offline_indicator.dart';

import 'bloc/home_event.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const OfflineIndicator(), // High-visibility status bar
      Expanded(
        child:
          CustomScrollView(
            slivers: [
              _buildAppBar(context),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: BlocBuilder<HomeBloc, HomeState>(
                    builder: (context, state) {
                      if (state is HomeLoading) return const Center(child: CircularProgressIndicator());
                      if (state is HomeLoaded) {
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            AIInsightCard(insight: state.aiInsight),
                            const SizedBox(height: 24),
                            Text("Your Day at a Glance", style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
                            const SizedBox(height: 10),
                            _buildGrid(state.dailyLog, context),
                            const SizedBox(height: 24),
                            _buildQuickActions(context),
                          ],
                        );
                      }
                      return const Text("Something went wrong");
                    },
                  ),
                ),
              ),
            ],
          ),),
        ],
      ),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return SliverAppBar.large(
      title: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Good Morning,"),
          Text("Alex", style: TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
      actions: [
        IconButton(onPressed: () {}, icon: const Icon(Icons.calendar_month)),
        IconButton(onPressed: () {
          Navigator.pushNamed(context, RouteGenerator.login);
          // context.read<HomeBloc>().add(LogoutRequested());
        }, icon: const Icon(Icons.settings_outlined)),
      ],
    );
  }

  Widget _buildGrid(dynamic log, BuildContext context) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      mainAxisSpacing: 16,
      crossAxisSpacing: 16,
      childAspectRatio: 0.85,
      padding: const EdgeInsets.all(0.0),
      children: [
        MetricCard(
          title: "Hydration",
          value: "${log.waterMl}ml",
          goal: "Goal: 2500ml",
          icon: Icons.water_drop,
          color: Colors.blue.shade100,
          progress: log.waterMl / 2500,
        ),
        MetricCard(
          title: "Sleep",
          value: "${log.sleepHours}h",
          goal: "Goal: 8h",
          icon: Icons.bed_rounded,
          color: Colors.indigo.shade100,
          progress: log.sleepHours / 8,
        ),
        MetricCard(
          title: "Exercise",
          value: "45m",
          goal: "Goal: 60m",
          icon: Icons.fitness_center,
          color: Colors.orange.shade100,
          progress: 0.75,
        ),
        MetricCard(
          title: "Mood",
          value: log.mood,
          goal: "Checked-in",
          icon: Icons.face_retouching_natural,
          color: Colors.pink.shade100,
          progress: 1.0,
        ),
      ],
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Quick Log", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        Row(
          children: [
            _actionBtn(context, "+ 250ml Water", Icons.local_drink, () {
              context.read<HomeBloc>().add(AddWaterEvent(250));
            }),
            const SizedBox(width: 12),
            _actionBtn(context, "Log Workout", Icons.play_arrow, () {}),
          ],
        ),
      ],
    );
  }

  Widget _actionBtn(BuildContext context, String label, IconData icon, VoidCallback onTap) {
    return Expanded(
      child: FilledButton.tonalIcon(
        onPressed: onTap,
        icon: Icon(icon, size: 18),
        label: Text(label),
        style: FilledButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 16)),
      ),
    );
  }
}