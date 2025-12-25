import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:gradution_project/core/firebase/firebase.dart';
import 'package:gradution_project/core/style_color/style_color.dart';
import 'package:gradution_project/core/style_color/text_style.dart';
import 'package:gradution_project/core/widget/custom_button.dart';
import 'package:gradution_project/core/widget/or_divider.dart';
import 'package:gradution_project/feather/auth/cubit/logic.dart';
import 'package:gradution_project/feather/auth/cubit/state.dart';
import 'package:gradution_project/feather/auth/login/login.dart';
import 'package:gradution_project/feather/auth/widget/custome_form_text_field.dart';



// class MySignupPage extends StatefulWidget {
//   const MySignupPage({super.key});

//   @override
//   State<MySignupPage> createState() => _MySignupPageState();
// }

// class _MySignupPageState extends State<MySignupPage> {
//   final emailController = TextEditingController();
//   final passwordController = TextEditingController();
//   final nameController = TextEditingController();

//   @override
//   Widget build(BuildContext context) {
//     return BlocProvider(
//       create: (context) => LoginCubit(FirebaseDB()),
//       child: BlocConsumer<LoginCubit, LoginState>(
//         listener: (context, state) {
//           if (state is LoginSuccess) {
//             Navigator.pushReplacement(
//               context,
//               MaterialPageRoute(
//                 builder: (_) => const HomeScreen(),
//               ),
//             );
//           } else if (state is LoginError) {
//             ScaffoldMessenger.of(context).showSnackBar(
//               SnackBar(content: Text(state.message)),
//             );
//           }
//         },
//         builder: (context, state) {
//           return Scaffold(
//             backgroundColor: AppColors.scaffoldBackground,
//             appBar: AppBar(
//               backgroundColor: AppColors.scaffoldBackground,
//               elevation: 0,
//               title: Text(
//                 "Signup",
//                 style: TextStyle(color: AppColors.fontcolor),
//               ),
//               centerTitle: true,
//             ),
//             body: SingleChildScrollView(
//               padding: const EdgeInsets.all(16),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const SizedBox(height: 16),

//                   const Text('Email'),
//                   const SizedBox(height: 8),
//                   TextField(
//                     controller: emailController,
//                     decoration: _inputDecoration('email'),
//                   ),

//                   const SizedBox(height: 16),
//                   const Text('Name'),
//                   const SizedBox(height: 8),
//                   TextField(
//                     controller: nameController,
//                     decoration: _inputDecoration('name'),
//                   ),

//                   const SizedBox(height: 16),
//                   const Text('Password'),
//                   const SizedBox(height: 8),
//                   TextField(
//                     controller: passwordController,
//                     obscureText: true,
//                     decoration: _inputDecoration('password'),
//                   ),

//                   const SizedBox(height: 32),

//                   Center(
//                     child: state is LoginLoading
//                         ? const CircularProgressIndicator()
//                         : ElevatedButton(
//                             onPressed: () {
//                               context.read<LoginCubit>().Login(
//                                     email: emailController.text,
//                                     password: passwordController.text,
//                                     name: nameController.text,
//                                   );
//                             },
//                             style: ElevatedButton.styleFrom(
//                               backgroundColor: AppColors.buttoncolor,
//                               padding: const EdgeInsets.symmetric(
//                                 horizontal: 40,
//                                 vertical: 14,
//                               ),
//                               shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(12),
//                               ),
//                             ),
//                             child: const Text(
//                               'Login',
//                               style: TextStyle(
//                                 fontSize: 16,
//                                 fontWeight: FontWeight.bold,
//                                 color: AppColors.fontcolor1,
//                               ),
//                             ),
//                           ),
//                   ),
//                 ],
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }

//   InputDecoration _inputDecoration(String hint) {
//     return InputDecoration(
//       hintText: hint,
//       border: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(16),
//       ),
//       contentPadding: const EdgeInsets.symmetric(
//         horizontal: 16,
//         vertical: 14,
//       ),
//     );
//   }
// }

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<SignUpScreen> {
  @override
  Widget build(BuildContext context) {
    TextEditingController emailController = TextEditingController();
    TextEditingController nameController = TextEditingController();
    TextEditingController passwordController = TextEditingController();

    return Scaffold(
      backgroundColor: AppColors.primary,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: BlocConsumer<AuthCubit, AuthState>(
                listener: (context, state) {
                  if (state is AuthSuccess) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(state.message),
                        backgroundColor: Colors.green,
                      ),
                    );
                    //navigate to login screen
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return LoginScreen();
                        },
                      ),
                    );
                  } else if (state is AuthFailure) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(state.error),
                        backgroundColor: Colors.red,
                      ),
                    );
                  }
                },
                builder: (context, state) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Text('Login', style: AppTextStyles.h2),
                      const SizedBox(height: 24),

                      const Align(
                        alignment: Alignment.centerLeft,
                        child: Text('Email', style: AppTextStyles.label),
                      ),
                      const SizedBox(height: 8),
                      CustomeFormTextField(
                        controller: emailController,
                        icon: Icons.alternate_email,
                        text: 'email',
                      ),
                      const SizedBox(height: 16),

                      const Align(
                        alignment: Alignment.centerLeft,
                        child: Text('Name', style: AppTextStyles.label),
                      ),
                      const SizedBox(height: 8),
                      CustomeFormTextField(
                        controller: nameController,
                        icon: Icons.person_outline,
                        text: 'name',
                      ),
                      const SizedBox(height: 16),

                      const Align(
                        alignment: Alignment.centerLeft,
                        child: Text('Password', style: AppTextStyles.label),
                      ),
                      const SizedBox(height: 8),
                      CustomeFormTextField(
                        controller: passwordController,
                        icon: Icons.lock_outline,
                        text: 'password',
                      ),
                      const SizedBox(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          TextButton(
                            onPressed: () {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (context) {
                                    return LoginScreen();
                                  },
                                ),
                              );
                            },
                            child: Text(
                              'have an account?',
                              style: AppTextStyles.label,
                            ),
                          ),
                        ],
                      ),
                      CustomeButton(
                        text: 'Sign-Up',
                        onTap: () {
                          BlocProvider.of<AuthCubit>(context).signUp(
                            emailController.text,
                            passwordController.text,
                            nameController.text,
                          );
                        },
                      ),
                      const SizedBox(height: 16),

                      const OrDivider(),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
