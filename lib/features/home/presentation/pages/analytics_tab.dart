import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/analytical_bloc.dart';

class AnalyticsPage extends StatelessWidget {
  const AnalyticsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Weekly Insights")),
      body: BlocBuilder<AnalyticsBloc, AnalyticsState>(
        builder: (context, state) {
          if (state is AnalyticsLoading) return const Center(child: CircularProgressIndicator());
          if (state is AnalyticsLoaded) {
            return ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _buildChartSection(context, "Hydration (ml)", _WaterBarChart(state.weeklyLogs)),
                const SizedBox(height: 24),
                _buildChartSection(context, "Sleep (hours)", _SleepLineChart(state.weeklyLogs)),
              ],
            );
          }
          return const Center(child: Text("No data found for this week."));
        },
      ),
    );
  }

  Widget _buildChartSection(BuildContext context, String title, Widget chart) {
    return Card(
      elevation: 0,
      color: Theme.of(context).colorScheme.surfaceVariant.withOpacity(0.3),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 24),
            SizedBox(height: 200, child: chart),
          ],
        ),
      ),
    );
  }
}

class _WaterBarChart extends StatelessWidget {
  final List<dynamic> logs;
  const _WaterBarChart(this.logs);

  @override
  Widget build(BuildContext context) {
    return BarChart(
      BarChartData(
        gridData: const FlGridData(show: false),
        borderData: FlBorderData(show: false),
        titlesData: const FlTitlesData(show: false),
        barGroups: logs.asMap().entries.map((e) {
          return BarChartGroupData(
            x: e.key,
            barRods: [
              BarChartRodData(
                toY: e.value.waterMl.toDouble(),
                color: Colors.blueAccent,
                width: 16,
                borderRadius: BorderRadius.circular(4),
              )
            ],
          );
        }).toList(),
      ),
    );
  }
}

class _SleepLineChart extends StatelessWidget {
  final List<dynamic> logs;
  const _SleepLineChart(this.logs);

  @override
  Widget build(BuildContext context) {
    return LineChart(
      LineChartData(
        gridData: const FlGridData(show: false),
        titlesData: const FlTitlesData(show: false),
        borderData: FlBorderData(show: false),
        lineBarsData: [
          LineChartBarData(
            spots: logs.asMap().entries.map((e) => FlSpot(e.key.toDouble(), e.value.sleepHours)).toList(),
            isCurved: true,
            color: Colors.indigo,
            barWidth: 4,
            belowBarData: BarAreaData(show: true, color: Colors.indigo.withOpacity(0.1)),
          ),
        ],
      ),
    );
  }
}