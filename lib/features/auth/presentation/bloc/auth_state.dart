import 'package:se7ety/features/auth/data/models/user_type_enum.dart';

class AuthState {}

class AuthInitialState extends AuthState {}

class AuthSuccessState extends AuthState {
  final UserTypeEnum userTypeEnum;
  AuthSuccessState({required this.userTypeEnum});
}

class AuthErrorState extends AuthState {
  final String errorMessage;
  AuthErrorState(this.errorMessage);
}

class AuthLoadingState extends AuthState {}

class DoctorRegisterationState extends AuthState {}
