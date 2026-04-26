import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/controller/home_controller.dart';
import 'package:flutter_application_1/core/constant/color.dart';

import 'package:flutter_application_1/view/widget/home/circulercontainer.dart';
import 'package:flutter_application_1/view/widget/home/roundedimagee.dart';
import 'package:get/get.dart';

class CarusSlider extends GetView<HomeControllerImp> {
  CarusSlider({super.key, required this.banners});
  final List banners;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CarouselSlider.builder(
          itemCount: 4, // عدد الكونتينرات
          itemBuilder: (context, index, realIndex) {
            // نحدد التدرج حسب الفهرس
            final gradient =
                controller.gradients[index % controller.gradients.length];

            return AnimatedContainer(
              // margin: EdgeInsets.only(bottom: 3, right: 3),
              duration: const Duration(seconds: 1),
              curve: Curves.easeInOut,
              // margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 20),/
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(25),
                gradient: LinearGradient(
                  colors: gradient,
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: [
                  BoxShadow(
                    color: gradient[1].withOpacity(0.4),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: RoundedImage(imageUrl: banners[index]),

              //
              // Center(
              //   child: Text(
              //     'Item ${index + 1}',
              //     style: const TextStyle(
              //       fontSize: 20,
              //       fontWeight: FontWeight.bold,
              //       color: Colors.white,
              //       shadows: [
              //         Shadow(
              //           blurRadius: 5,
              //           color: Colors.black45,
              //           offset: Offset(1, 1),
              //         ),
              //       ],
              //     ),
              //   ),
              // ),
            );
          },
          options: CarouselOptions(
            height: 220,
            enlargeCenterPage: true,

            autoPlayInterval: const Duration(seconds: 3),
            onPageChanged: (index, reason) {
              controller.updatePageIndicatr(index);

              //  setState(() => currentIndex = index);
            },
            viewportFraction: 1.0,
          ),
        ),

        SizedBox(height: 10),
        Center(
          child: Obx(
            () => Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (int i = 0; i < banners.length; i++)
                  CirrculerContainer(
                    width: 20,
                    height: 3,
                    margin: EdgeInsets.only(right: 10),
                    backgroundColor: controller.carouselCurentIndex.value == i
                        ? AppColor.color5
                        : AppColor.color3,
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

  // items:
                   
  //                   banners
  //                       .map(
  //                         (url) => RoundedImage(
  //                           imageUrl: url,
  //                           color: AppColor.primaryColor,
  //                         ),
  //                       )
  //                       .toList(),

