import 'package:se7ety/features/auth/data/models/user_type_enum.dart';

class AuthEvent {}

class LoginEvent extends AuthEvent {
  final UserTypeEnum userType;
  LoginEvent({required this.userType});
}

class RegisterEvent extends AuthEvent {
  final UserTypeEnum userType;
  RegisterEvent({required this.userType});
}

class DoctorRegisterationEvent extends AuthEvent {}
