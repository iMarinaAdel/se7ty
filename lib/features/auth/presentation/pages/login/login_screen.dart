import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:se7ety/core/components/buttons/main_button.dart';
import 'package:se7ety/core/components/inputs/custom_text_field.dart';
import 'package:se7ety/core/constants/app_image.dart';
import 'package:se7ety/core/extentions/app_regex.dart';
import 'package:se7ety/core/extentions/dialogs.dart';
import 'package:se7ety/core/routes/navigations.dart';
import 'package:se7ety/core/routes/routes.dart';
import 'package:se7ety/core/utils/app_colors.dart';
import 'package:se7ety/core/utils/text_styles.dart';
import 'package:se7ety/features/auth/data/models/user_type_enum.dart';
import 'package:se7ety/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:se7ety/features/auth/presentation/bloc/auth_event.dart';
import 'package:se7ety/features/auth/presentation/bloc/auth_state.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key, required this.userType});
  final UserTypeEnum userType;

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool isLoading = false;

  String handleUserType() {
    return widget.userType == UserTypeEnum.doctor ? 'دكتور' : 'مريض';
  }

  @override
  Widget build(BuildContext context) {
    var bloc = context.read<AuthBloc>();
    return Scaffold(
      body: BlocListener<AuthBloc, AuthState>(
        listener: (BuildContext context, AuthState state) {
          if (state is AuthLoadingState) {
            showLoadingDialog(context);
          } else if (state is AuthErrorState) {
            pop(context);
            showMyDialog(context, state.errorMessage);
          } else if (state is AuthSuccessState) {
            pop(context);
            showMyDialog(
              context,
              "تم تسجيل الدخول بنجاح",
              type: DialogType.success,
            );
            log("success");
          }
        },
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 40, 20, 20),
            child: Center(
              child: SingleChildScrollView(
                child: Form(
                  key: bloc.formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Image.asset(AppImages.logo, width: 250, height: 250),
                      const Gap(20),
                      Text(
                        'سجل دخول الان كـ "${handleUserType()}"',
                        style: TextStyles.title,
                      ),
                      const Gap(30),
                      CustomTextField(
                        textAlign: TextAlign.left,
                        keyboardType: TextInputType.emailAddress,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'من فضلك ادخل الايميل';
                          } else if (!AppRegex.isEmailValid(value)) {
                            return 'من فضلك ادخل الايميل صحيحا';
                          }
                          return null;
                        },
                        controller: bloc.emailController,
                        hintText: "Marina@gmail.com",
                        suffixIcon: Icon(
                          Icons.email_rounded,
                          color: AppColors.primaryColor,
                        ),
                      ),
                      const Gap(20),
                      CustomTextField(
                        controller: bloc.passwordController,
                        isPassword: true,
                        textAlign: TextAlign.left,
                        keyboardType: TextInputType.visiblePassword,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'من فضلك ادخل كلمة السر';
                          }
                          if (value.length < 6) {
                            return 'كلمة السر يجب ان تكون 6 احرف على الاقل';
                          }
                          return null;
                        },
                        hintText: "************",
                        suffixIcon: const Icon(
                          Icons.lock,
                          color: AppColors.primaryColor,
                        ),
                      ),
                      const Gap(10),
                      Align(
                        alignment: AlignmentDirectional.centerEnd,
                        child: TextButton(
                          onPressed: () {
                            // TODO: Navigate to forgot password screen
                          },
                          child: Text(
                            'نسيت كلمة السر؟',
                            style: TextStyles.body.copyWith(
                              color: AppColors.primaryColor,
                            ),
                          ),
                        ),
                      ),
                      const Gap(30),
                      MainButton(
                        text: isLoading
                            ? 'جاري تسجيل الدخول...'
                            : 'تسجيل الدخول',
                        onPressed: () {
                          if (bloc.formKey.currentState!.validate()) {
                            bloc.add(LoginEvent(userType: widget.userType));
                          }
                        },
                      ),
                      const Gap(20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text('ليس لديك حساب؟', style: TextStyles.body),
                          TextButton(
                            onPressed: () {
                              pushWithReplacement(
                                context,
                                Routes.register,
                                extra: widget.userType,
                              );
                            },
                            child: Text(
                              'سجل الان',
                              style: TextStyles.body.copyWith(
                                color: AppColors.primaryColor,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
