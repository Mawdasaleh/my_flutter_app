import 'package:flutter/material.dart';
import 'package:flutter_application_1/controller/onboarding_controller.dart';
import 'package:flutter_application_1/core/constant/color.dart';
import 'package:flutter_application_1/data/datasource/static/static.dart';
import 'package:get/get.dart';

class CustoumDotscontroller extends StatelessWidget {
  const CustoumDotscontroller({super.key});
    
  @override
  Widget build(BuildContext context) {
    Get.put(OnBoardingControllerImp(),);
    return  GetBuilder<OnBoardingControllerImp>(
        builder: (controller) => Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ...List.generate(
                    boarding.length,
                    (index) => AnimatedContainer(
                      key: UniqueKey(),
                          margin: const EdgeInsets.only(right: 5),
                          duration: const Duration(milliseconds: 900),
                          width: controller.currentPage == index ? 20 : 5,
                          height: 6,
                          decoration: BoxDecoration(
                              color: AppColor.primaryColor,
                              borderRadius: BorderRadius.circular(10)),
                        ))
              ],
            ));
  }
}