import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:image_picker/image_picker.dart';
import 'package:se7ety/core/components/buttons/main_button.dart';
import 'package:se7ety/core/components/inputs/custom_text_field.dart';
import 'package:se7ety/core/constants/app_image.dart';
import 'package:se7ety/core/extentions/dialogs.dart';
import 'package:se7ety/core/extentions/image_uploader.dart';
import 'package:se7ety/core/routes/navigations.dart';
import 'package:se7ety/core/utils/app_colors.dart';
import 'package:se7ety/core/utils/text_styles.dart';
import 'package:se7ety/features/auth/data/models/specializations.dart';
import 'package:se7ety/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:se7ety/features/auth/presentation/bloc/auth_event.dart';
import 'package:se7ety/features/auth/presentation/bloc/auth_state.dart';

class DoctorRegistrationScreen extends StatefulWidget {
  const DoctorRegistrationScreen({super.key});

  @override
  State<DoctorRegistrationScreen> createState() =>
      _DoctorRegistrationScreenState();
}

class _DoctorRegistrationScreenState extends State<DoctorRegistrationScreen> {
  String? imagePath;
  File? file;
  String? profileUrl;

  Future<void> pickImage() async {
    final pickedFile = await ImagePicker().pickImage(
      source: ImageSource.camera,
    );

    if (pickedFile != null) {
      setState(() {
        imagePath = pickedFile.path;
        file = File(pickedFile.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    var bloc = context.read<AuthBloc>();
    return Scaffold(
      appBar: AppBar(title: Text("اكمال عمليه التسجيل ")),
      body: BlocListener<AuthBloc, AuthState>(
        listener: (BuildContext context, AuthState state) {
          if (state is AuthLoadingState) {
            showLoadingDialog(context);
          } else if (state is DoctorRegisterationState) {
            pop(context);
            log("success");
            // push to main
          } else if (state is AuthErrorState) {
            pop(context);
            showMyDialog(context, state.errorMessage);
          }
        },
        child: SingleChildScrollView(
          child: Center(
            child: Padding(
              padding: EdgeInsets.fromLTRB(30, 20, 20, 20),
              child: Form(
                key: bloc.formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    GestureDetector(
                      onTap: () async {
                        await pickImage();
                      },
                      child: Stack(
                        children: [
                          CircleAvatar(
                            radius: 65,
                            backgroundImage: file != null
                                ? FileImage(file!)
                                : AssetImage(AppImages.logo) as ImageProvider,
                          ),
                          Positioned(
                            bottom: -5,
                            right: 0,
                            child: CircleAvatar(
                              radius: 20,
                              backgroundColor: AppColors.whiteColor,
                              child: Icon(
                                Icons.camera_alt,
                                color: AppColors.primaryColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Gap(20),

                    Column(
                      children: [
                        Row(children: [Text("التخصص", style: TextStyles.body)]),
                        Gap(10),
                        Container(
                          decoration: BoxDecoration(
                            color: AppColors.accentColor,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: DropdownButton<String>(
                            underline: const SizedBox(),
                            padding: EdgeInsets.fromLTRB(8, 5, 13, 5),
                            isExpanded: true,
                            hint: Text(
                              "اختر التخصص",
                              style: TextStyles.caption.copyWith(
                                color: AppColors.darkColor.withValues(
                                  alpha: .5,
                                ),
                              ),
                            ),
                            icon: Icon(
                              Icons.keyboard_arrow_down_rounded,
                              color: AppColors.primaryColor,
                            ),
                            value: bloc.selectedSpecialization,
                            items: [
                              for (var spec in Specializations.specializations)
                                DropdownMenuItem(
                                  value: spec,
                                  child: Text(spec),
                                ),
                            ],
                            onChanged: (value) {
                              setState(() {
                                bloc.selectedSpecialization = value;
                              });
                            },
                          ),
                        ),
                        Gap(10),
                        Row(
                          children: [
                            Text("نبذه تعريفيه", style: TextStyles.body),
                          ],
                        ),
                        Gap(10),
                        CustomTextField(
                          controller: bloc.bioController,
                          maxLines: 3,
                          hintText:
                              'سجل المعلومات الطبية العامة مثل تعليمك الأكاديمي وخبراتك السابقة...',
                          validator: (value) {
                            if (value!.isEmpty) {
                              return 'من فضلك ادخل النبذة التعريفية';
                            } else {
                              return null;
                            }
                          },
                        ),
                        Gap(10),
                        Divider(),
                        Gap(10),
                        Row(
                          children: [
                            Text("عنوان العيادة", style: TextStyles.body),
                          ],
                        ),
                        Gap(10),
                        CustomTextField(
                          controller: bloc.addressController,
                          hintText: '5 شارع مصدق - الدقي - الجيزة',
                          validator: (value) {
                            if (value!.isEmpty) {
                              return 'من فضلك ادخل عنوان العيادة';
                            } else {
                              return null;
                            }
                          },
                        ),
                        Gap(10),
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                "ساعات العمل من",
                                style: TextStyles.body,
                              ),
                            ),
                            Expanded(
                              child: Text("الي", style: TextStyles.body),
                            ),
                          ],
                        ),
                        Gap(10),
                        Row(
                          children: [
                            Expanded(
                              child: CustomTextField(
                                onTap: () {
                                  showStartTimePicker(bloc);
                                },
                                controller: bloc.openHourController,
                                suffixIcon: Icon(Icons.access_time_filled),
                                keyboardType: TextInputType.datetime,
                                hintText: '09:00 ص',
                                readOnly: true,
                                validator: (value) {
                                  if (value!.isEmpty) {
                                    return 'من فضلك ادخل وقت فتح العيادة';
                                  } else {
                                    return null;
                                  }
                                },
                              ),
                            ),
                            Gap(10),
                            Expanded(
                              child: CustomTextField(
                                controller: bloc.closeHourController,
                                onTap: () {
                                  showEndTimePicker(bloc);
                                },
                                hintText: '09:00 م',
                                keyboardType: TextInputType.datetime,
                                suffixIcon: Icon(Icons.access_time_filled),
                                readOnly: true,
                                validator: (value) {
                                  if (value!.isEmpty) {
                                    return 'من فضلك ادخل وقت غلق العيادة';
                                  } else {
                                    return null;
                                  }
                                },
                              ),
                            ),
                          ],
                        ),
                        Gap(10),
                        Divider(),
                        Gap(10),
                        Row(
                          children: [
                            Text("رقم الهاتف 1", style: TextStyles.body),
                          ],
                        ),
                        Gap(10),
                        CustomTextField(
                          inputFormatters: [
                            FilteringTextInputFormatter.allow(
                              RegExp(r'[0-9+]'),
                            ),
                            LengthLimitingTextInputFormatter(11),
                          ],
                          controller: bloc.phone1Controller,
                          hintText: "+201298384765",
                          keyboardType: TextInputType.number,
                          validator: (value) {
                            if (value!.isEmpty) {
                              return "من فضلك ادخل رقم الهاتف";
                            } else {
                              return null;
                            }
                          },
                        ),
                        Gap(10),
                        Row(
                          children: [
                            Text(
                              'رقم الهاتف 2 (اختياري)',
                              style: TextStyles.body.copyWith(
                                color: AppColors.darkColor,
                              ),
                            ),
                          ],
                        ),
                        Gap(10),
                        CustomTextField(
                          inputFormatters: [
                            FilteringTextInputFormatter.allow(
                              RegExp(r'[0-9+]'),
                            ),
                            LengthLimitingTextInputFormatter(11),
                          ],
                          controller: bloc.phone2Controller,
                          keyboardType: TextInputType.number,
                          hintText: '+20xxxxxxxxxx',
                        ),
                        Gap(20),
                        MainButton(
                          text: "تسجيل",
                          onPressed: () async {
                            if (bloc.formKey.currentState!.validate()) {
                              if (file != null) {
                                bloc.imageUrl =
                                    await uploadImageToCloudinary(file!) ?? '';
                                bloc.add(DoctorRegisterationEvent());
                              } else {
                                showMyDialog(
                                  context,
                                  'من فضلك قم باختيار صورة الصفحة الشخصية',
                                );
                              }
                            }
                          },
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

  Future<void> showStartTimePicker(AuthBloc bloc) async {
    final startTimePicked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (startTimePicked != null) {
      bloc.openHourController.text = startTimePicked.hour.toString();
    }
  }

  Future<void> showEndTimePicker(AuthBloc bloc) async {
    final endTimePicked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(
        DateTime.now().add(const Duration(minutes: 15)),
      ),
    );
    if (endTimePicked != null) {
      bloc.closeHourController.text = endTimePicked.hour.toString();
    }
  }
}
