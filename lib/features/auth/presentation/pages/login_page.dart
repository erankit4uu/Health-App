import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/utils/routes/route_generator.dart';
import '../../../../core/utils/theme/AppColors.dart' as AppColors;
import '../bloc/auth_bloc.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            // Required: a list of at least two colors
            colors: <Color>[
              AppColors.primaryContainer, // A deep blue
              AppColors.background, // A lighter blue
            ],
            // Optional: define the start and end points
            begin: AlignmentGeometry.topStart,
            end: AlignmentGeometry.bottomEnd,
            // Optional: define color stop fractions (0.0 to 1.0)
            // stops: [0.0, 1.0],
          ),
        ),
        child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text("Welcome Back",
                    style: Theme.of(context)
                        .textTheme
                        .headlineLarge
                        ?.copyWith(fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                const Text("Your health assistant is waiting for you."),
                const SizedBox(height: 32),
                TextField(
                  controller: _emailController,
                  decoration: const InputDecoration(
                      labelText: "Email",
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(30)))),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: _passwordController,
                  decoration: const InputDecoration(
                      labelText: "Password",
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(30)))),
                  obscureText: true,
                ),
                const SizedBox(height: 24),
                BlocConsumer<AuthBloc, AuthState>(listener: (context, state) {
                  if (state is Unauthenticated) {
                    ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("Not authorized")));
                  }
                  if (state is Authenticated) {
                    Navigator.pushNamedAndRemoveUntil(
                        context, RouteGenerator.mainScreen, (route) => false);
                  }
                }, builder: (context, state) {
                  if (state is AuthLoading)
                    return const CircularProgressIndicator();
                  return ElevatedButton(
                    onPressed: () {
                      context.read<AuthBloc>().add(LoginRequested(
                          _emailController.text, _passwordController.text));
                    },
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      backgroundColor: AppColors.primary,
                    ),
                    child: Container(
                        width: MediaQuery.sizeOf(context).width,
                        child: Center(
                          child: Text(
                            "Login",
                            style: TextStyle(
                              color: AppColors.background,
                            ),
                          ),
                        )),
                  );
                }),
                SizedBox(
                  height: 20,
                ),
                TextButton(
                  onPressed: () =>
                      Navigator.pushNamed(context, RouteGenerator.register),
                  child: const Text(
                    "Don't have an account? Sign Up",

                  ),
                )
              ],
            )),
      ),
    );
  }
}
