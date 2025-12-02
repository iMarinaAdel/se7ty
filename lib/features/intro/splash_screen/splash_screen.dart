import 'package:flutter/material.dart';
import 'package:se7ety/core/constants/app_image.dart';
import 'package:se7ety/core/routes/navigations.dart';
import 'package:se7ety/core/routes/routes.dart';
import 'package:se7ety/core/services/local/shared_pref.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  @override
  void initState() {
    bool isOnBoardingShown = SharedPref.getIsOnBoardingShown() ?? false;
    // String? userType =
    //     FirebaseAuth.instance.currentUser?.photoURL; // null or 1 or 2
    Future.delayed(const Duration(seconds: 2), () {
      if (isOnBoardingShown) {
        pushWithReplacement(context, Routes.welcome);
      } else {
        pushWithReplacement(context, Routes.onboarding);
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: Image.asset(AppImages.logo, width: 300, height: 300)),
    );
  }
}
