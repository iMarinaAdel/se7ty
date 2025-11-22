import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:se7ety/core/components/buttons/main_button.dart';
import 'package:se7ety/core/constants/app_image.dart';
import 'package:se7ety/core/routes/navigations.dart';
import 'package:se7ety/core/routes/routes.dart';
import 'package:se7ety/core/utils/app_colors.dart';
import 'package:se7ety/core/utils/text_styles.dart';
import 'package:se7ety/features/auth/data/models/user_type_enum.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Image.asset(
            AppImages.welcome,
            fit: BoxFit.cover,
            height: double.infinity,
          ),

          PositionedDirectional(
            top: 100,
            start: 20,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "اهلا بك ",
                  textAlign: TextAlign.right,
                  style: TextStyles.title.copyWith(fontSize: 32),
                ),
                const Gap(15),
                Text(
                  'سجل واحجز عند دكتورك وانت فالبيت',
                  style: TextStyles.body,
                ),
              ],
            ),
          ),
          PositionedDirectional(
            bottom: 100,
            start: 20,
            end: 20,

            child: Container(
              width: double.infinity,
              height: 300,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: AppColors.primaryColor.withValues(alpha: .5),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withValues(alpha: .3),
                    blurRadius: 15,
                    offset: const Offset(5, 5),
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  children: [
                    Gap(10),
                    Text(
                      "سجل دلوقتي ك ",
                      style: TextStyles.body.copyWith(
                        fontSize: 20,
                        color: AppColors.whiteColor,
                      ),
                    ),
                    Gap(40),
                    MainButton(
                      height: 70,
                      text: "دكتور",
                      textColor: AppColors.darkColor,
                      onPressed: () {
                        pushTo(
                          context,
                          Routes.login,
                          extra: UserTypeEnum.doctor,
                        );
                      },
                      bgColor: AppColors.accentColor.withValues(alpha: 0.8),
                    ),
                    Gap(20),
                    MainButton(
                      height: 70,
                      text: "مريض",
                      textColor: AppColors.darkColor,
                      onPressed: () {
                        pushTo(
                          context,
                          Routes.login,
                          extra: UserTypeEnum.patient,
                        );
                      },
                      bgColor: AppColors.accentColor.withValues(alpha: 0.8),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
