import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:health_habit_assistant/features/auth/presentation/pages/login_page.dart';
import 'package:health_habit_assistant/features/home/presentation/bloc/analytical_bloc.dart';
import 'package:health_habit_assistant/features/home/presentation/bloc/home_event.dart';
import 'core/utils/routes/route_generator.dart';
import 'features/home/presentation/bloc/navigation_bloc.dart';
import 'features/home/presentation/home_screen.dart';
import 'injector_container.dart' as di;
import 'features/auth/presentation/bloc/auth_bloc.dart';
import '../../../../core/utils/theme/AppColors.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  await di.init();
  runApp(const HabitApp());
}

class HabitApp extends StatelessWidget {
  const HabitApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => di.sl<AuthBloc>()..add(AuthCheckRequested())),
        BlocProvider(create: (_) => di.sl<HomeBloc>()..add(LoadHabits())),
        BlocProvider(create: (context) => di.sl<NavigationBloc>()),
        BlocProvider(create: (context) => di.sl<AnalyticsBloc>()..add(LoadWeeklyData())),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: myTheme,
        initialRoute: RouteGenerator.login,
        onGenerateRoute: RouteGenerator.generateRoute,
      ),
    );
  }
}