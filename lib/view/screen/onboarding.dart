import 'package:flutter/material.dart';
import 'package:flutter_application_1/controller/onboarding_controller.dart';

import 'package:flutter_application_1/view/widget/onboarding/custombuttonboard.dart';
import 'package:flutter_application_1/view/widget/onboarding/customslider.dart';

import 'package:flutter_application_1/view/widget/onboarding/dotscontroller.dart';
import 'package:get/get.dart';

class Onboarding extends StatelessWidget {
  const Onboarding({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(OnBoardingControllerImp());
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(flex: 2, child: CustomSlider()),
            SizedBox(height: 20),
            Expanded(
              flex: 1,
              child: Column(
                children: [
                  CustoumDotscontroller(),
                  Spacer(flex: 1),
                  CustomButtonOnBoarding(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
