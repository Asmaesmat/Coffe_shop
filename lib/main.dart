import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gradution_project/core/firebase/firebase.dart';
import 'package:gradution_project/feather/auth/cubit/logic.dart';
import 'package:gradution_project/feather/auth/signup/signup.dart';
import 'package:gradution_project/firebase_options.dart';

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MultiBlocProvider(
//       providers: [
//         BlocProvider<SignupCubit>(
//           create: (context) => SignupCubit(FirebaseDB()),
//         ),
//       ],
//       child: const MaterialApp(
//         debugShowCheckedModeBanner: false,
//         home: login,
//       ),
//     );
//   }
// }


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions .currentPlatform);

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: MultiBlocProvider(
        providers: [
          //auth cubit
          BlocProvider(
            create: (context) => AuthCubit(firebaseDB: FirebaseDB()),
          ),
        ],
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          home: SignUpScreen(),
        ),
      ),
    );
  }
}
