import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:health_habit_assistant/core/utils/theme/AppColors.dart' as AppColors;
import 'package:health_habit_assistant/features/auth/data/models/user_model.dart';
import 'package:health_habit_assistant/features/auth/presentation/bloc/auth_bloc.dart';


class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _otpController = TextEditingController();

  // Controllers
  final _fName = TextEditingController();
  final _lName = TextEditingController();
  final _email = TextEditingController();
  final _phone = TextEditingController(text: "+995");
  final _pass = TextEditingController();

  // void _showOtpDialog(String vId) {
  //   showModalBottomSheet(
  //     context: context,
  //     isScrollControlled: true,
  //     shape: const RoundedRectangleBorder(
  //       borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
  //     ),
  //     builder: (context) => Padding(
  //       padding: EdgeInsets.only(
  //         bottom: MediaQuery.of(context).viewInsets.bottom,
  //         left: 24,
  //         right: 24,
  //         top: 32,
  //       ),
  //       child: Column(
  //         mainAxisSize: MainAxisSize.min,
  //         children: [
  //           const Text(
  //             "Verify Phone",
  //             style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
  //           ),
  //           const SizedBox(height: 16),
  //           TextField(
  //             controller: _otpController,
  //             keyboardType: TextInputType.number,
  //             textAlign: TextAlign.center,
  //             decoration: const InputDecoration(
  //               hintText: "Enter 6-digit code",
  //               border: OutlineInputBorder(),
  //             ),
  //           ),
  //           const SizedBox(height: 24),
  //           const SizedBox(height: 32),
  //         ],
  //       ),
  //     ),
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;

    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is Unauthenticated)
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text("unorthorized")));
        if (state is Authenticated)
          Navigator.pushReplacementNamed(context, '/home');
      },
      child: Scaffold(
        // appBar: AppBar(title: const Text("Registration"), backgroundColor: AppColors.primaryDark,),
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
          child: Stack(
            children: [
              // Image.asset(
              //   'images/login_back.png',
              //   fit: BoxFit.cover,
              //   height: height,
              // )
              _appBar(),
              Form(
                key: _formKey,
                child: ListView(
                  padding: const EdgeInsets.all(24),
                  children: [
                    SizedBox(height: height * 0.1),

                    _buildField("First Name", _fName, Icons.person),
                    _buildField("Last Name", _lName, Icons.person),
                    _buildField("Email", _email, Icons.email),
                    _buildField("Phone", _phone, Icons.phone, isPhone: true),
                    _buildField("Password", _pass, Icons.lock, isPass: true),
                    const SizedBox(height: 32),

                    BlocBuilder<AuthBloc, AuthState>(
                      builder: (context, state) {
                        if (state is AuthLoading)
                          return const Center(child: CircularProgressIndicator());
                        return Column(
                          children: [
                            // ElevatedButton(
                            //   style: ElevatedButton.styleFrom(
                            //     minimumSize: const Size(double.infinity, 50),
                            //   ),
                            //   onPressed: () {
                            //     if (_formKey.currentState!.validate()) {
                            //       context.read<AuthBloc>().add(
                            //         OtpRequested(_phone.text),
                            //       );
                            //     }
                            //   },
                            //   child: const Text("Register Phone Number"),
                            // ),
                            SizedBox(height: height * 0.05,),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                minimumSize: const Size(double.infinity, 50),
                                backgroundColor: AppColors.primary
                              ),
                              onPressed: () {
                                if (_formKey.currentState!.validate()) {
                                  context.read<AuthBloc>().add(
                                    RegisterSubmitted(
                                       _email.text,
                                       _pass.text,
                                       UserModel(
                                        uid: '',
                                        firstName: _fName.text,
                                        lastName: _lName.text,
                                        phoneNumber: _phone.text,
                                        email: _email.text,
                                        password: _pass.text.trim(),
                                      ),
                                    ),
                                  );
                                }
                              },
                              child: const Text("Register with email", style: TextStyle(color: AppColors.background),),
                            ),
                          ],
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _appBar(){
    return InkWell(
      onTap: (){
        Navigator.pop(context);
      },
      child: Container(
          height: 100,
          child: AppBar(
            title:  Text("Registration", style: TextStyle(color: AppColors.primary),),
            leading: Icon(Icons.arrow_back_ios, color: AppColors.primary,),
            backgroundColor: Colors.transparent,
          )),
    );
  }

  Widget _buildField(
      String label,
      TextEditingController ctrl,
      IconData icon, {
        bool isPass = false,
        bool isPhone = false,
      }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: ctrl,
        obscureText: isPass,
        cursorColor: AppColors.onPrimaryContainer,
        style: TextStyle(color: AppColors.primary),
        keyboardType: isPhone ? TextInputType.phone : TextInputType.text,
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(color: AppColors.primary),
          iconColor: AppColors.background,
          prefixIcon: Icon(icon, color: AppColors.primary,),
          border: const OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(30))),
        ),
        validator: (v) => v!.isEmpty ? "Required" : null,
      ),
    );
  }
}
