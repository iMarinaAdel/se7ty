import 'package:se7ety/core/constants/app_image.dart';

class OnboardingModel {
  final String title;
  final String body;
  final String image;

  OnboardingModel({
    required this.title,
    required this.body,
    required this.image,
  });
}

List<OnboardingModel> onboardingList = [
  OnboardingModel(
    image: AppImages.onboarding1Svg,
    title: 'ابحث عن دكتور متخصص',
    body: 'اكتشف مجموعة واسعة من الأطباء الخبراء والمتخصصين في مختلف المجالات.',
  ),
  OnboardingModel(
    image: AppImages.onboarding2Svg,
    title: 'سهولة الحجز',
    body: 'احجز المواعيد بضغطة زرار في أي وقت وفي أي مكان.',
  ),
  OnboardingModel(
    image: AppImages.onboarding3Svg,
    title: 'آمن وسري',
    body: 'كن مطمئنًا لأن خصوصيتك وأمانك هما أهم أولوياتنا.',
  ),
];
