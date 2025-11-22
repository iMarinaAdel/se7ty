import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:se7ety/core/components/buttons/main_button.dart';
import 'package:se7ety/core/components/inputs/custom_text_field.dart';
import 'package:se7ety/core/constants/app_image.dart';
import 'package:se7ety/core/extentions/app_regex.dart';
import 'package:se7ety/core/routes/navigations.dart';
import 'package:se7ety/core/routes/routes.dart';
import 'package:se7ety/core/utils/app_colors.dart';
import 'package:se7ety/core/utils/text_styles.dart';
import 'package:se7ety/features/auth/data/models/user_type_enum.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key, required this.userType});
  final UserTypeEnum userType;

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final nameController = TextEditingController();
  bool isLoading = false;

  String handleUserType() {
    return widget.userType == UserTypeEnum.doctor ? 'دكتور' : 'مريض';
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 40, 20, 20),
          child: Center(
            child: SingleChildScrollView(
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Image.asset(AppImages.logo, width: 250, height: 250),
                    const Gap(20),
                    Text(
                      'سجل حساب جديد كـ "${handleUserType()}"',
                      style: TextStyles.title,
                    ),
                    const Gap(30),
                    CustomTextField(
                      textAlign: TextAlign.right,
                      keyboardType: TextInputType.name,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'من فضلك ادخل الاسم';
                        }
                        return null;
                      },
                      controller: nameController,
                      hintText: "الاسم",
                      suffixIcon: Icon(
                        Icons.person,
                        color: AppColors.primaryColor,
                      ),
                    ),
                    const Gap(20),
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
                      controller: emailController,
                      hintText: "Marina@gmail.com",
                      suffixIcon: Icon(
                        Icons.email_rounded,
                        color: AppColors.primaryColor,
                      ),
                    ),
                    const Gap(20),
                    CustomTextField(
                      controller: passwordController,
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
                      text: isLoading ? 'جاري تسجيل الدخول...' : 'تسجيل الدخول',
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          if (widget.userType == UserTypeEnum.doctor) {
                            pushWithReplacement(
                              context,
                              Routes.doctorRegistration,
                            );
                          }
                        }
                      },
                    ),
                    const Gap(20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('لدى حساب؟', style: TextStyles.body),
                        TextButton(
                          onPressed: () {
                            pushWithReplacement(
                              context,
                              Routes.login,
                              extra: widget.userType,
                            );
                          },
                          child: Text(
                            "سجل دخول",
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
    );
  }
}
