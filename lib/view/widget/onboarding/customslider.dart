import 'package:flutter/material.dart';
import 'package:flutter_application_1/controller/onboarding_controller.dart';

import 'package:flutter_application_1/data/datasource/static/static.dart';
import 'package:get/get.dart';

class CustomSlider extends GetView<OnBoardingControllerImp> {
  
  const CustomSlider({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return PageView.builder(
      scrollDirection: Axis.horizontal,
      controller: controller.pageController,

      itemCount: boarding.length,
      onPageChanged: (val) {
        controller.onPageChanged(val);
      },
      itemBuilder: (context, i) => Column(
        key: UniqueKey(),
        children: [
          Expanded(
            child:
                // Container(
                // padding: const EdgeInsets.symmetric(horizontal: defaultPadding),
                //       decoration: BoxDecoration(
                //   color: AppColor.primaryColor,
                // shape: BoxShape.circle,
                // image:DecorationImage(image: AssetImage(onboarding[i].image!),fit: BoxFit.cover) ,
                // ),
                // child:
                Image.asset(boarding[i].image!, fit: BoxFit.fill),
          ),
          // ),
          const SizedBox(height: 60),
          Text(
            boarding[i].title!,
            style: Theme.of(context).textTheme.headlineLarge!,
          ),

          const SizedBox(height: 20),
          Container(
            width: double.infinity,
            alignment: Alignment.center,
            child: Text(
              boarding[i].body!,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall!,
            ),
          ),
        ],
      ),
    );
  }
}
