import 'package:flutter/material.dart';
import 'package:flutter_application_1/controller/onboarding_controller.dart';
import 'package:get/get.dart';

import '../../../core/constant/color.dart';

class CustomButtonOnBoarding extends GetView<OnBoardingControllerImp> {
  const CustomButtonOnBoarding({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return
   
     Container(
      margin: const EdgeInsets.only(bottom: 30),
      height: 40,
      child:
 

       MaterialButton(
          padding: const EdgeInsets.symmetric(horizontal: 100, vertical: 0),
          
        
          onPressed: () {
            controller.next();
          },
          color:AppColor.lightprimaryColor,
          child: Text("8".tr,style:Theme.of(context).textTheme.headlineSmall!.copyWith(fontWeight: FontWeight.bold,color: AppColor.primaryColor)),
    ));
  }
}