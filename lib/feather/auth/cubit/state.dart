// abstract class SignupState {}

// class SignupInitial extends SignupState {}

// class SignupLoading extends SignupState {}

// class SignupSuccess extends SignupState {}

// class SignupError extends SignupState {
//   final String message;
//   SignupError(this.message);
// }


// abstract class LoginState {}

// class  LoginInitial extends  LoginState {}

// class  LoginLoading extends  LoginState {}

// class  LoginSuccess extends  LoginState {}

// class  LoginError extends  LoginState {
//   final String message;
//    LoginError(this.message);
// }


import 'package:gradution_project/core/firebase/models/user_model.dart';

abstract class AuthState {}

class AuthInitial extends AuthState {}

// sign up
///////////
class AuthLoading extends AuthState {}

class AuthSuccess extends AuthState {
  final String message;
  AuthSuccess(this.message);
}

class AuthFailure extends AuthState {
  final String error;
  AuthFailure(this.error);
}

//////////
//login states
class LoginLoading extends AuthState {}

class LoginSuccess extends AuthState {
  final UserModel info;
  LoginSuccess(this.info);
}

class LoginFailure extends AuthState {
  final String error;
  LoginFailure(this.error);
}
