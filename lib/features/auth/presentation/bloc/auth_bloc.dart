import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:se7ety/core/services/local/shared_pref.dart';
import 'package:se7ety/features/auth/data/models/doctor_model.dart';
import 'package:se7ety/features/auth/data/repo/auth_repo.dart';
import 'package:se7ety/features/auth/presentation/bloc/auth_event.dart';
import 'package:se7ety/features/auth/presentation/bloc/auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final nameController = TextEditingController();

  final bioController = TextEditingController();
  final openHourController = TextEditingController();
  final closeHourController = TextEditingController();
  final addressController = TextEditingController();
  final phone1Controller = TextEditingController();
  final phone2Controller = TextEditingController();
  String imageUrl = '';
  String? selectedSpecialization;

  AuthBloc() : super(AuthInitialState()) {
    on<AuthEvent>((event, emit) async {
      if (event is LoginEvent) {
        await login(event, emit);
      } else if (event is RegisterEvent) {
        await register(event, emit);
      } else if (event is DoctorRegisterationEvent) {
        await update(event, emit);
      }
    });
  }

  Future<void> register(RegisterEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoadingState());
    final result = await AuthRepo.register(
      name: nameController.text,
      email: emailController.text,
      password: passwordController.text,
      userType: event.userType,
    );
    result.fold(
      (error) {
        emit(AuthErrorState(error));
      },
      (data) {
        emit(AuthSuccessState(userTypeEnum: data));
      },
    );
  }

  Future<void> login(LoginEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoadingState());
    var result = await AuthRepo.signIn(
      email: emailController.text,
      password: passwordController.text,
      userType: event.userType,
      name: nameController.text,
    );
    result.fold(
      (error) {
        emit(AuthErrorState(error));
      },
      (data) {
        emit(AuthSuccessState(userTypeEnum: data));
      },
    );
  }

  Future<void> update(
    DoctorRegisterationEvent event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoadingState());
    var doctorModel = DoctorModel(
      image: imageUrl,
      uid: SharedPref.getUserId(),
      bio: bioController.text,
      openHour: openHourController.text,
      closeHour: closeHourController.text,
      address: addressController.text,
      phone1: phone1Controller.text,
      phone2: phone2Controller.text,
      specialization: selectedSpecialization ?? "",
    );
    var result = await AuthRepo.update(doctorModel);
    result.fold(
      (error) {
        emit(AuthErrorState(error));
      },
      (data) {
        emit(DoctorRegisterationState());
      },
    );
  }
}
