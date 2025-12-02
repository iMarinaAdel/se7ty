import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:se7ety/core/components/buttons/main_button.dart';
import 'package:se7ety/core/routes/navigations.dart';
import 'package:se7ety/core/routes/routes.dart';
import 'package:se7ety/core/services/local/shared_pref.dart';
import 'package:se7ety/core/utils/app_colors.dart';
import 'package:se7ety/core/utils/text_styles.dart';
import 'package:se7ety/features/intro/onboarding/onbaoding_model.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  int currentPage = 0;
  var controller = PageController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.whiteColor,
        actions: [
          Padding(
            padding: const EdgeInsets.only(left: 10),
            child: currentPage < 2
                ? TextButton(
                    onPressed: () {
                      SharedPref.isOnBoardingShown(true);
                      pushWithReplacement(context, Routes.welcome);
                    },
                    child: Text("تخطي", style: TextStyles.title),
                  )
                : null,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 40),
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: controller,
                onPageChanged: (int index) {
                  setState(() {
                    currentPage = index;
                  });
                },
                itemBuilder: (BuildContext context, int index) {
                  return Center(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        SvgPicture.asset(
                          onboardingList[index].image,
                          width: 500,
                          height: 500,
                        ),
                        Text(
                          onboardingList[index].title,
                          style: TextStyles.title,
                          textAlign: TextAlign.center,
                        ),
                        Gap(20),
                        Text(
                          onboardingList[index].body,
                          style: TextStyles.body,
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  );
                },
                itemCount: onboardingList.length,
              ),
            ),
            SizedBox(
              height: 50,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SmoothPageIndicator(
                    controller: controller,
                    count: 3,
                    onDotClicked: (index) {
                      controller.animateToPage(
                        index,
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      );
                    },
                    effect: WormEffect(
                      activeDotColor: AppColors.primaryColor,
                      dotColor: AppColors.greyColor,
                      spacing: 5,
                      dotHeight: 10,
                      dotWidth: 15,
                    ),
                  ),
                  if (currentPage == 2)
                    MainButton(
                      text: "هيا بنا",
                      onPressed: () {
                        SharedPref.isOnBoardingShown(true);
                        pushWithReplacement(context, Routes.welcome);
                      },
                      width: 100,
                      height: 50,
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
