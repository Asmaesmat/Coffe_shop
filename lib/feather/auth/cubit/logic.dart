


import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gradution_project/core/firebase/firebase.dart';
import 'package:gradution_project/feather/auth/cubit/state.dart';


// class SignupCubit extends Cubit<SignupState> {
//   final FirebaseDB firebaseDB;

//   SignupCubit(this.firebaseDB) : super(SignupInitial());

//   Future<void> signup({
//     required String email,
//     required String password,
//     required String name,
//   }) async {
//     emit(SignupLoading());

//     try {
//       await firebaseDB.signup(
//         email: email,
//         password: password,
//         name: name,
//       );

//       emit(SignupSuccess());
//     } catch (e) {
//       emit(SignupError(e.toString()));
//     }
//   }
// }


// class LoginCubit extends Cubit<LoginState> {
//   final FirebaseDB firebaseDB;

//   LoginCubit(this.firebaseDB) : super(LoginInitial());

//   Future<void> Login({
//     required String email,
//     required String password,
//     required String name,
//   }) async {
//     emit(LoginLoading());

//     try {
//       await firebaseDB.login(
//         email: email,
//         password: password,
//         name: name,
//       );

//       emit(LoginSuccess());
//     } catch (e) {
//       emit(LoginError(e.toString()));
//     }
//   }
// }


class AuthCubit extends Cubit<AuthState> {
  AuthCubit({required this.firebaseDB}) : super(AuthInitial());
  final FirebaseDB firebaseDB;

  //sign up
  Future<void> signUp(String email, String password, String name) async {
    emit(AuthLoading());
    try {
      await firebaseDB.signUp(email, password, name);
      emit(AuthSuccess('User registered successfully'));
    } catch (e) {
      emit(AuthFailure('Error registering user: $e'));
    }
  }

  //login
  Future<void> login(String email, String password) async {
    emit(LoginLoading());
    try {
      final userModel = await firebaseDB.login(email, password);
      emit(LoginSuccess(userModel));
    } catch (e) {
      emit(LoginFailure('Error logging in user: $e'));
    }
  }
}